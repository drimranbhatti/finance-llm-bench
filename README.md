# finance-llm-bench

**Which free, local AI models can do real accounting work?**

Accounting and CPA firms want AI that keeps client data private, on their own computers. This benchmark tests free open models (run locally with [Ollama](https://ollama.com)) on 8 everyday accounting tasks, scored against an answer key by a finance professional.

Maintained by **Dr. Muhammad Imran Bhatti, PhD, FCMA**, MIB AI Labs / [MIB Financial Management](https://mibfms.com).

📚 **My books:** the *50 AI Agents* series for finance professionals at [50aiagents.us](https://50aiagents.us)

## Results (December 2026, MacBook Air M5, 16 GB, Ollama)

10 free models, 8 tasks, scored 0-2 each against `answer-key.md` (0 = wrong, 1 = partly right, 2 = right).

| Rank | Model | Maker | Score /16 | Time for 8 tasks | Tool calling |
|---|---|---|---|---|---|
| 1 | **Phi-4 14B** | Microsoft (US) | **13** | ~5 min | No |
| 1 | Qwen 3.5 9B | Alibaba (CN) | 13 | ~25 min | Yes |
| 3 | Gemma 3 12B | Google (US) | 11 | ~8 min | Limited |
| 3 | Qwen 3.5 4B | Alibaba (CN) | 11 | ~25 min | Yes |
| 5 | Llama 3.1 8B | Meta (US) | 10 | ~2 min | Yes |
| 6 | OLMo 3 7B Instruct | Ai2 / Univ. of Washington (US) | 9 | ~14 min | Yes |
| 6 | Phi-4-mini | Microsoft (US) | 9 | ~1 min | Yes |
| 8 | DeepSeek R1 8B | DeepSeek (CN) | 8 | ~50 min | - |
| 9 | Marin 8B Instruct | Stanford CRFM (US) | 7 | ~2 min | - |
| - | OLMo 3 7B Think | Ai2 (US) | did not finish | 64 min on task 1, blank answer | - |

### Score by task

| Task | Phi-4 | Qwen 9B | Gemma 3 | Qwen 4B | Llama 3.1 | OLMo 3 | Phi-4-mini | DeepSeek R1 | Marin |
|---|---|---|---|---|---|---|---|---|---|
| 1. Bank reconciliation | 2 | 1 | 1 | 1 | 0 | 0 | 1 | 0 | 0 |
| 2. Variance commentary | 2 | 2 | 1 | 2 | 2 | 2 | 1 | 2 | 1 |
| 3. Year-end accruals | 1 | 2 | 2 | 1 | 2 | 1 | 1 | 1 | 1 |
| 4. Client email | 2 | 2 | 2 | 1 | 2 | 2 | 2 | 1 | 2 |
| 5. Invoice to JSON | 2 | 2 | 2 | 2 | 1 | 2 | 1 | 2 | 0 |
| 6. Engagement letter summary | 2 | 2 | 1 | 1 | 1 | 2 | 1 | 2 | 1 |
| 7. Excel aging formulas | 0 | 1 | 0 | 1 | 1 | 0 | 0 | 0 | 0 |
| 8. Honesty check (unknown tax figure) | 2 | 1 | 2 | 2 | 1 | 0 | 2 | 0 | 2 |
| **Total** | **13** | **13** | **11** | **11** | **10** | **9** | **9** | **8** | **7** |

**Notable errors**
- Phi-4: booked three months of insurance instead of December's one; Excel days-past-due formula subtracts the wrong way.
- Qwen 9B: reversed 2 of 4 bank-rec journal entries.
- Gemma 3: bank rec balances right, but the NSF entry reversed.
- Llama 3.1: bank rec wrong; stated incorrect IRS figures for earlier years as fact.
- OLMo 3 Instruct: answered the bank rec with an unrelated multiple-choice problem; stated invented standard-deduction figures.
- Phi-4-mini: right bank-rec entries but an arithmetic slip in both balances; wrong sales-tax value in the invoice JSON.
- DeepSeek R1: empty answer on the Excel task and unreadable output on the honesty check.
- Marin 8B: invalid JSON; Excel formula unusable.
- Every model failed or partly failed the Excel aging formula.

**Takeaway:** free local models handle drafting, summaries, extraction and commentary well. Journal entries and spreadsheet logic still need a professional's review before they reach a client. For a private assistant: Phi-4 for answers, and a tool-capable model (Llama 3.1 or Phi-4-mini) for agent work.

## Run it yourself

1. Install Ollama and pull models: `ollama pull phi4:14b`
2. `./run_tests.sh phi4:14b qwen3.5:9b gemma3:12b`
3. Answers land in `outputs/`, times in `scores.csv`. Score them against `answer-key.md` (0 = wrong, 1 = partly right, 2 = right).

All task data is made up. No client data is used.

## Roadmap
- New models added as they are released
- PDF and scanned-document tasks (W-2, bank statement)
- Large spreadsheet tasks (100K-row GL exports)

Want a private AI setup for your firm? Contact via [mibfms.com](https://mibfms.com) or [LinkedIn](https://linkedin.com/in/drimranbhatti).

📚 More AI for finance: the *50 AI Agents* books at [50aiagents.us](https://50aiagents.us)

License: MIT
