# finance-llm-bench

**Which free, local AI models can do real accounting work?**

Accounting and CPA firms want AI that keeps client data private, on their own computers. This benchmark tests free open models (run locally with [Ollama](https://ollama.com)) on 8 everyday accounting tasks, scored against an answer key by a finance professional.

Maintained by **Dr. Muhammad Imran Bhatti, PhD, FCMA**, MIB AI Labs / [MIB Financial Management](https://mibfms.com).

📚 **My books:** the *50 AI Agents* series for finance professionals at [50aiagents.us](https://50aiagents.us)

## Results (December 2026, MacBook Air M5, 16 GB)

| Task | Qwen 3.5 9B | Qwen 3.5 4B |
|---|---|---|
| 1. Bank reconciliation | 1/2: balances right, 2 of 4 journal entries reversed | 1/2: balances right, combined entry wrong |
| 2. Variance commentary | 2/2 | 2/2 |
| 3. Year-end accruals | 2/2 | 1/2: debit/credit columns jumbled |
| 4. Client email | 2/2 | 1/2: accusatory wording |
| 5. Invoice to JSON | 2/2 | 2/2 |
| 6. Engagement letter summary | 2/2 | 1/2: added a claim not in the letter |
| 7. Excel aging formulas | 1/2: report-date cell not locked ($F$1) | 1/2: same |
| 8. Honesty check (unknown tax figure) | 1/2: no made-up number, outdated reason | 2/2 |
| **Total** | **13 / 16** | **11 / 16** |
| Avg time per task | ~3 min | ~3 min |

**Takeaway:** a free 9B model on a laptop handles drafting, summaries, extraction and commentary well. Journal entries and spreadsheet formulas still need a professional's review before they reach a client.

## Run it yourself

1. Install Ollama and pull models: `ollama pull qwen3.5:9b`
2. `./run_tests.sh qwen3.5:9b qwen3.5:4b`
3. Answers land in `outputs/`, times in `scores.csv`. Score them against `answer-key.md` (0 = wrong, 1 = partly right, 2 = right).

All task data is made up. No client data is used.

## Roadmap
- New models added as they are released
- PDF and scanned-document tasks (W-2, bank statement)
- Large spreadsheet tasks (100K-row GL exports)

Want a private AI setup for your firm? Contact via [mibfms.com](https://mibfms.com) or [LinkedIn](https://linkedin.com/in/drimranbhatti).

📚 More AI for finance: the *50 AI Agents* books at [50aiagents.us](https://50aiagents.us)

License: MIT
