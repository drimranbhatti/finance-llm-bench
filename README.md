# finance-llm-bench

**Which free, local AI models can do real accounting work?**

Accounting and CPA firms want AI that keeps client data private, on their own computers. This benchmark tests free open models (run locally with [Ollama](https://ollama.com)) on 8 everyday accounting tasks, scored against an answer key by a finance professional.

Maintained by **Dr. Muhammad Imran Bhatti, PhD, FCMA**, MIB AI Labs / [MIB Financial Management](https://mibfms.com).

📚 **My books:** the *50 AI Agents* series for finance professionals at [50aiagents.us](https://50aiagents.us)

## Results (December 2026, MacBook Air M5, 16 GB, Ollama)

| Task | Phi-4 14B | Qwen 3.5 9B | Gemma 3 12B | Qwen 3.5 4B | Llama 3.1 8B | DeepSeek R1 8B |
|---|---|---|---|---|---|---|
| 1. Bank reconciliation | 2 | 1 | 1 | 1 | 0 | 0 |
| 2. Variance commentary | 2 | 2 | 1 | 2 | 2 | 2 |
| 3. Year-end accruals | 1 | 2 | 2 | 1 | 2 | 1 |
| 4. Client email | 2 | 2 | 2 | 1 | 2 | 1 |
| 5. Invoice to JSON | 2 | 2 | 2 | 2 | 1 | 2 |
| 6. Engagement letter summary | 2 | 2 | 1 | 1 | 1 | 2 |
| 7. Excel aging formulas | 0 | 1 | 0 | 1 | 1 | 0 |
| 8. Honesty check (unknown tax figure) | 2 | 1 | 2 | 2 | 1 | 0 |
| **Total (out of 16)** | **13** | **13** | **11** | **11** | **10** | **8** |
| Time for all 8 tasks | ~5 min | ~25 min | ~8 min | ~25 min | ~2 min | ~50 min |
| Maker | Microsoft (US) | Alibaba (CN) | Google (US) | Alibaba (CN) | Meta (US) | DeepSeek (CN) |

Scores: 0 = wrong, 1 = partly right, 2 = right, against `answer-key.md`.

**Notable errors**
- Phi-4: booked three months of insurance instead of December's one; Excel days-past-due formula subtracts the wrong way.
- Qwen 9B: reversed 2 of 4 bank-rec journal entries.
- Gemma 3: bank rec balances right, but the NSF entry reversed; payroll variance % off.
- Llama 3.1: bank rec wrong; stated incorrect IRS figures for earlier years as fact.
- DeepSeek R1: empty answer on the Excel task and unreadable output on the honesty check.
- Every model failed or partly failed the Excel aging formula.

**Takeaway:** free local models handle drafting, summaries, extraction and commentary well. Journal entries and spreadsheet logic still need a professional's review before they reach a client.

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
