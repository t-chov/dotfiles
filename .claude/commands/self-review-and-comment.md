---
description: 自分が作成したプルリクをレビューする
argument-hint: [PR番号]
arguments:
  - name: pr_number
    description: 関連するGitHub pull request番号 or URL
    required: true
---
## Your task

1. PR作成者の確認
   - `gh pr view $pr_number --json author --jq '.author.login'` と `gh api user --jq '.login'` を比較し、自分が作成した PR か確認する
   - 自分の PR でない場合は「このコマンドは自分が作成した PR のみを対象としています」と警告を出してコマンドを終了する
2. `/self-review PR #$pr_number` を実行して、指定した PR をレビューする
   - 必要に応じてコードの修正を実施する
3. 出力結果が英語であれば、日本語化する
4. 日本語化したレビュー結果をコメントする
5. 該当するPRとは別に解消したほうが良い問題があれば、`review-improvement` ラベル付きの issue を作成する
   - PR内で完結する指摘のみの場合はスキップする
   - 複数の問題がある場合は、問題ごとに個別の issue を作成する
   - `gh issue create --label review-improvement --title "[レビュー改善] <概要>" --body "<Markdown形式で問題の説明・改善提案・該当箇所・優先度を記載>"` で作成する

## Constraints

- approve など、PRの承認状態に関係するステータスは変更しない
