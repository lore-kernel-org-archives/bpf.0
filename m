Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385305;
	b=BjLykx1PjcnL20jOsSqRtBwr0S5XQnc6z5ssMJst+FaTbJMezFNGAKH+et7zNBi4sePV
	 ddXzjABfdmFaTtwPv4fKwRii+3y0Ugspo5eA6O+6EZSlSKWvS1RRNiPC5tT8Wn/J3dD2J
	 XpVAKaF4biuQqzVxNn3GkS2Rnnqfu7R/bvRFknnEMO2uGY69ntZg4UQ1o/m839dL7gp5e
	 pXZrF0G336MJiMT0vXYav+WHisvDxsTzJcAP7e6x0EFISN52y2BA4B9mbau1+zyz1bJEO
	 fz2I+BtblLqohwp0CXcjQOhhGK8FA8kasu1ik7WaVCFI0dW7WH8JQORxvWND9w/HC3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385305;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=iOJZJWDGmjuYnAMe8FKFXhZdXn5wPw/rft/OdjFOoG0=;
	b=AAAZM+hL7eydWhaAjbTSbd/vRcwtM6xCKHR417nXDtomLkWQuSWCgAqRLn9PI5mNM82L
	 ezCAv4GHePU4+Exs73W+yzWUfinMlSddUh2G8S7ADYLyZ+wvI1I11SMjQsZ2ye8JOBI09
	 OVaNQbMwAMQpYuH43YbJfhDKDIx9t8Acr1ZaUlvtRpfNvgWFUoDq723z37X4jEcSGERIZ
	 +4aCy+9YjumHIxU9Y10XA6c0YzETUKPGagb9of6zwYHoiFuJOypLthEecD8AjeurTtNcP
	 GmD2nu0UpenESJ7VtXiXH31i+++lUivXt/tW56WJPdnQIy0SwF2TDGgHMt5fLnSZEsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F38606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 01:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-91c1f548f87so16231286d6.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:41:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385303; x=1797990103;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iOJZJWDGmjuYnAMe8FKFXhZdXn5wPw/rft/OdjFOoG0=;
        b=PN7xrnydMQVMIW8RddjXtr8f73hwZ5i8J4uWxNRupIy64tbtVfuPT9QXg6y+XWueoV
         IHEudM1WuN2bKEnwwxgtJQPdyokMdtRTNWumAes+yFWs65r8cDKQ9fyGWgl9UIgzYiyG
         u2iepH7AFp0FAtV8PCBf/kttqRbFXXlp6Be7rSyZp1e7wVrPXfPQkTguPPw6E+9YbXBb
         cDDC66qF295dqxqFGYT8Z2r2EmFFg9tFpFfqWmAT1UIjKHnIpTsEULHfsmCV6u6Zfhg6
         jBqTmoqzASbO/V2HsWRu0nDBao1jyS5HgGfJ9Etev1AbyTr7N/xj9tiDIU3wr3Jzixt/
         5Sdg==
X-Forwarded-Encrypted: i=1; AL+hErGchjHGCvuQ13ORLe6/DOTblo1QDLxb5HehFrtGwQMHvF25pT1yIxkya+B2LKJF5ZzFSDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtP3QsXOSxRMWAHh+C/CTgk8eqDP5ICIKfgrOkQ8NitsNr8cL3
	UXJfXLUmEMqbrr8dD9dK5bpkFH7qq8vQ+GAjfDI0b6j9eB399wvhek3x
X-Gm-Gg: AZFdTZfEOMdpdBbfEm4U474A8WsdgQkY3fJ/O8TzMPoSi+mpazP1tQNwF6wDrVCx51G
	734tWdkCgJhs7DPBJk0Hx0BDXIRBscak22LyFY2FxDSu8F+CyujG/bTg0sdPYBR9aQnpFVRmm6e
	pDGHQJUt+f0QnB9OiFCE4/Df4qg7fAhEffVmh5erHBWlSX8GziTTpxpfqAAyclu5Q5zfNQM9gLH
	gC0W2ekv/EYGkGQvYeqVxfm8SjfBv65R7op/4XhCdOswNR6Wvv924jN5PWrDTLumM6+QdxbADrS
	Kvvgiv6NObj67/1IJjU4SAqqo83co7ic9pLuGdgTMKEE39wD1FOTm5n7FjMoKyI4ZBzznpqxIL0
	25880e07oFMKzZAYwS6vuVO7vVn2Ypws1upvVm81mWzMSw5Uzvz4yIGiurDrDnZrD4UogbX0bFK
	E/MNRCoJRFuLXz5Q3wzrtN6bRLeznW2RiZB3jBdvU16gwCnJ6zfU81lbnIvuS1n2wsqWrjOJZ0C
	3ot2UQZ8IkhqecgabRUAGp8daHKFWQxcT0Cpb8xTBOG0ALhbkGedICG/BLB3HoSnjZYp9rHn7jJ
	n8WnpOvXwCvnoTQ89Ypp7tgWVfpnVXs7PRburRnU7NSJaXJcrlsuhUQcvDS7TMAWFmSuaG76Mgm
	ZZCJbLrmdzqiQg7frS205UfwMByybqjq0lygW3nM1IVu9f5fwXhslSaxyETGices0h7fP0WMphA
	==
X-Received: by 2002:a0c:e016:0:b0:921:3766:8315 with SMTP id 6a1803df08f44-92436844555mr14868936d6.35.1797385303267;
        Tue, 15 Dec 2026 17:41:43 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435824798sm7683396d6.32.2026.12.15.17.41.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:41:42 -0800 (PST)
From: Tamir Duberstein <tamird@kernel.org>
Subject: [PATCH bpf-next v4 0/5] bpf: Fix ring buffer wrap and missed
 wakeups
Date: Tue, 15 Dec 2026 20:40:07 -0500
Message-Id: <20261215-bpf-ringbuf-fixes-v4-0-4cf8b13d31ed@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/32QwQ7CIBBEf8VwFgNspdWT/2E8FFgqamiFttGY/
 ru0TYxG43EzM2+y8yARg8NItosHCdi76Gqfjmy5IPpY+gqpM+kmggnJJAeqGkuD85XqLLXuhpH
 ipiwUaMnFWpGUawJOQortyWj3eGvJYVZip06o2xE5eo8utnW4T/U9nxJ/mnpOGUUpICu4VrnId
 mcMHi+rOlRTQS/eEcUvhEgIAGuQwcYYC18IeCE4F+wXAhLC2lyXfG2khvwDMcx/Brx2acx2nuE
 wDE+AoWzBagEAAA==
X-Change-ID: 20260613-bpf-ringbuf-fixes-e9a8b3c6125b
To: Andrea Righi <arighi@nvidia.com>, Andrii Nakryiko <andrii@kernel.org>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Xu Kuohai <xukuohai@huawei.com>, 
 Bing-Jhong Billy Jheng <billy@starlabs.sg>, 
 Martin KaFai Lau <martin.lau@linux.dev>, 
 Daniel Borkmann <daniel@iogearbox.net>, Song Liu <song@kernel.org>, 
 Jiri Olsa <jolsa@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
 Shuah Khan <shuah@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, David Vernet <void@manifault.com>
Cc: linux-kselftest@vger.kernel.org, Andrii Nakryiko <andriin@fb.com>, 
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
 Andrew Werner <awerner32@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5120; i=tamird@kernel.org;
 h=from:subject:message-id; bh=DDya/BTL1LbAxthtdiX+6DIMFC3hGclxSa1m/Xt/i0E=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKb/zF8iasutT/KKfGu5r7vbbdTNUMJT/mFRHzEw5OW
 iHcPFmqYyILgxgXg6WYIkui6KG96am398hmvjsOM4eVCWSItEgDAxCwMPDlJuaVGukY6ZlqG+oZ
 GukY6BgzcHEKwFR/DWVkuNM/tS1dMX7W7t2r305bJr3oDPPSV9fdoxcohLTcadz8dj4jw6nCvbU
 r+fImfGH04Od2/BrpntfzIOOoRNMZ5YOds4W/8AAA
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

Fix native-width counter wrap in the kernel's user-ring consumer and
missed wakeups in libbpf's callback-based ring buffer consumer. Also fix
polling-thread cleanup in the BPF selftests and add bounded-consumption
and callback-semantics coverage.

The user-ring fix keeps position subtraction word-sized so it wraps with
the shared counters, while preserving -E2BIG for oversized samples.

The libbpf fix orders consumer-position publication before producer
rechecks and before bounded or callback-error returns. Use compiler
atomics and explicit full fences: acquire/release alone does not provide
portable StoreLoad ordering.

The caller-owned iterator proposed in v3 is dropped in favor of Kumar
Kartikeya Dwivedi's record API v2:
https://lore.kernel.org/bpf/cover.1797349889.git.memxor@gmail.com/

His series leaves callback consumption unchanged, so it does not replace
the libbpf wakeup fix here.

Patches 1-2 contain the user-ring wrap fix and the libbpf wakeup fix.
Patches 3-5 fix selftest worker lifetimes and test bounded wakeups and
callback semantics. Selftests follow at the end, as requested during
review.

This series targets bpf-next/for-next. The following patches from v2
were omitted in v3 after rebasing:

- 1/8, "libbpf: ringbuf: Honor zero consume bounds", was applied as
  40edacd47993.
- 2/8, "libbpf: ringbuf: Prevent NULL callback crash", was applied as
  c0628a0659b6.
- 3/8, "libbpf: ringbuf: Reject overwrite callback use", was applied as
  f756eedb24d4.
- 4/8, "libbpf: ringbuf: Handle position counter wrap", is superseded by
  Israel Téllez García's independently developed fix fdd4fad0bbbd.
- 5/8, "bpf: ringbuf: Handle pending position wrap", is superseded by
  Israel's independently developed fix 6ff5b56a50c5.

Andrew Werner found the counter-wrap and missed-wakeup failures while
implementing Aya's ring buffer reader. Aya's original implementation
contains the equality reasoning and edge-triggered regression test:
https://github.com/aya-rs/aya/commit/e2cf734490bc188bcedb1eac92d23d81123e42cd

Aya later fixed the consumer ordering with an explicit fence:
https://github.com/aya-rs/aya/commit/7277a57ea8cdb74918d3096a4b22b6d814481973

Earlier versions were developed with Codex (GPT-5.5). Codex (GPT-6)
assisted with addressing review and revising the fixes, tests, and
changelogs.

The v4 changes have not been built or run with the Linux BPF selftests.

Signed-off-by: Tamir Duberstein <tamird@kernel.org>
---
Changes in v4:
- Drop the caller-owned iterator and its tests in favor of Kumar's
  record API series, retaining the fixes and their regression tests.
- Combine the compiler-atomic conversion with the wakeup fix so arm64
  RCpc builds retain StoreLoad ordering in every intermediate commit.
- Separate worker lifetime cleanup from the bounded wakeup test and
  explain the polling thread's lifetime on error paths.
- Centralize successful try-joins and their ownership-state update.
- Link to v3: https://patch.msgid.link/20261120-bpf-ringbuf-fixes-v3-0-ff7ca15d6c37@kernel.org

Changes in v3:
- Combine the remaining fixes with a new caller-owned iterator and its
  tests, targeting bpf-next/for-next.
- Drop v2 patches 1-3, which were applied, and v2 patches 4-5, whose
  issues were independently fixed, as listed above.
- Preserve -E2BIG for oversized user-ring samples when validating the
  advertised window.
- Move the fixes' selftests to separate commits at the end.
- Simplify the wakeup fix's bound and error exits while retaining its
  fenced busy retry.
- Keep the compiler atomic stores on single lines and follow the BPF
  multiline comment style.
- Link to v2:
  https://lore.kernel.org/bpf/20260618-bpf-ringbuf-fixes-v2-0-33fde039ddf3@kernel.org/

Changes in v2:
- Fix additional native 32-bit wrap paths found by Sashiko review.
- Explain modular position comparisons and leave mixed-bitness ABI work
  separate.
- Preserve the wakeup handshake across bounded and callback returns.
- Follow BPF comment style and simplify wakeup test cleanup.
- Link to v1: https://patch.msgid.link/20260613-bpf-ringbuf-fixes-v1-0-e623481cb724@kernel.org

---
Tamir Duberstein (5):
      bpf: user_ringbuf: Handle position wrap
      libbpf: ringbuf: Prevent missed wakeups
      selftests/bpf: Fix ringbuf worker lifetimes
      selftests/bpf: Test bounded ringbuf wakeups
      selftests/bpf: Verify ringbuf callback semantics

 kernel/bpf/ringbuf.c                               |  11 +-
 tools/lib/bpf/libbpf.h                             |  23 +
 tools/lib/bpf/ringbuf.c                            |  36 +-
 tools/testing/selftests/bpf/prog_tests/ringbuf.c   | 508 ++++++++++++++-------
 tools/testing/selftests/bpf/progs/test_ringbuf_n.c |   2 +-
 5 files changed, 401 insertions(+), 179 deletions(-)
---
base-commit: d4c2f1852c7e4fac2c291eb804715c485a54ac01
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git master
change-id: 20260613-bpf-ringbuf-fixes-e9a8b3c6125b

Best regards,
--  
Tamir Duberstein <tamird@kernel.org>

