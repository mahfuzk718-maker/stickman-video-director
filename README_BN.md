# American Family Story Studio — GitHub Codespaces Starter

এটি `kaomei/stickman-video-director`-এর ওপর বসানোর জন্য একটি **কাস্টমাইজেশন/ডিপ্লয়মেন্ট স্টার্টার প্যাক**। এটি মূল ভিডিও ইঞ্জিনের বিকল্প নয় এবং একা ভিডিও রেন্ডার করে না।

## লক্ষ্য Workflow

1. Script / topic দিন।
2. AI Agent সম্পূর্ণ script, narration plan, scene breakdown এবং audio plan দেবে।
3. ব্যবহারকারী script অনুমোদন করবেন।
4. Agent B2 Colorful Hand-Drawn স্টাইলে opening 20-second preview তৈরি করবে।
5. ব্যবহারকারী preview অনুমোদন করবেন।
6. তবেই full asset generation, animation, captions, sound এবং MP4 render শুরু হবে।
7. Final MP4 ও project files GitHub-এ commit/push বা আলাদা করে download/export করুন।

## গুরুত্বপূর্ণ Cloud সীমাবদ্ধতা

GitHub Codespaces একটি cloud development VM, সারাক্ষণ চালু থাকা rendering server নয়। Codespace idle হলে থেমে যেতে পারে এবং সর্বোচ্চ lifetime সীমা আছে। দীর্ঘ render-এর আগে project save/commit করুন। বড় MP4 Git repository-তে commit না করে GitHub Release, external storage, বা Codespaces থেকে download/export করা ভালো।

## Deploy

### A. মূল প্রজেক্ট Fork করুন
1. খুলুন: https://github.com/kaomei/stickman-video-director
2. **Fork** চাপুন এবং নিজের GitHub account-এ fork তৈরি করুন।
3. Fork-এর root-এ এই ZIP-এর ফাইলগুলো upload/extract করে commit করুন (মূল Skill ফাইল overwrite করবেন না)।

### B. Codespaces চালু করুন
1. নিজের fork খুলুন।
2. **Code → Codespaces → Create codespace on main** নির্বাচন করুন।
3. Container তৈরি হওয়া পর্যন্ত অপেক্ষা করুন।
4. Terminal-এ চালান:

```bash
bash scripts/check_environment.sh
npx skills add kaomei/stickman-video-director --skill directing-stickman-videos
```

Skill install শেষ হলে Codespaces-এ ব্যবহৃত AI coding agent (যেমন Claude Code বা Codex-compatible agent) চালু/সংযুক্ত করুন। Agent-কে workspace file read/write এবং terminal command চালানোর অনুমতি দিতে হবে। Agent/provider authentication আলাদাভাবে লাগতে পারে।

### C. Agent-কে কাজ দিন
`studio/prompts/START_HERE_BN.md`-এর নির্দেশনা AI Agent-কে দিন। প্রথমে শুধু script + storyboard approval চাইবে। তোমার অনুমতি ছাড়া 20-second preview-এর বাইরে full production শুরু করবে না।

## Character Library
`studio/characters/`-এ ৯টি character profile আছে। এগুলো design specification; production-ready transparent PNG cutout নয়। Agent-কে প্রথমে David-এর master character reference তৈরি করতে বলুন, approve হলে সেটি asset হিসেবে সংরক্ষণ করুন। তারপর অন্য চরিত্র তৈরি করুন।

## Secrets
API key কখনো GitHub repository-তে লিখবেন না। Provider credentials agent-এর secure login অথবা Codespaces Secrets/Environment Secrets-এ রাখুন। `.env.example`-এ শুধু placeholder আছে।

## Rendering output
প্রজেক্টের আসল Skill B-mode runtime যে output path ব্যবহার করে, agent-কে আগে সেটি inspect করতে বলুন। Rendered MP4 `studio/projects/EP001/` বা `output/`-এ রাখতে বলুন। Render শেষ হলে MP4 ডাউনলোড/এক্সপোর্ট করুন। GitHub-এ বড় binary commit করার আগে storage policy বিবেচনা করুন।
