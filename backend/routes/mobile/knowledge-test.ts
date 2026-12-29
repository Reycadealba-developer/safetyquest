import { z } from "zod";
import { ApiError, limitAttempts } from "../../lib/auth";
import { database } from "../../lib/db";
import { body, endpoint, json } from "../../lib/http";
import { requireStudent } from "../../lib/mobile-auth";
import { progressId, testResult, type LearningProgress } from "../../lib/mobile-contract";
import { answerSchema } from "../../../shared/admin-schema";
import { testPercent } from "../../../shared/scoring";

const testSchema = z.object({
  moduleId: z.number().int().positive(),
  test: z.enum(["pre", "post"]),
  answers: z.array(answerSchema).min(1).max(40),
}).strict();

/** Records a lesson's pre-test or post-test. Each is taken once: the first result
    stays, so a resend or a second phone never replaces it. Only a lesson reset
    clears it. These scores never touch the practical grade, stars or averages. */
export const POST = endpoint(async request => {
  const data = testSchema.parse(await body(request));
  const { workspace, student } = await requireStudent(request);
  await limitAttempts(`mobile-test:${student.id}`);
  if (!workspace.state.modules.some(row => row.id === data.moduleId && row.status === "Published")) {
    throw new ApiError(404, "That lesson is not available.");
  }
  const { db } = await database();
  const records = db.collection<LearningProgress>("learning_progress");
  const _id = progressId(student.id, data.moduleId);
  const now = new Date().toISOString();
  await records.updateOne(
    { _id },
    { $setOnInsert: { studentId: student.id, sectionId: student.section, moduleId: data.moduleId, learned: false, quiz: 0, updatedAt: now } },
    { upsert: true },
  );
  if (data.test === "post" && !(await records.findOne({ _id }))?.pre) {
    throw new ApiError(409, "The pre-test for this lesson has not been recorded yet.");
  }
  // The missing-field guard is what makes the first result the one that stays.
  await records.updateOne(
    { _id, [data.test]: { $exists: false } },
    { $set: { [data.test]: testResult(data.answers, now), updatedAt: now } },
  );
  const saved = (await records.findOne({ _id }))?.[data.test];
  if (!saved) throw new ApiError(503, "The school server is busy. Your answers will be sent again shortly.");
  return json({ ok: true, score: testPercent(saved) });
});
