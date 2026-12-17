Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551029;
	b=fDZGKjVzXF85PJfiC9v7d4220VLxeW+bmus+KRFM8h7MtWxIAeJ8gq/CHlrwwrTTvT8P
	 BfNYaBuuhYL63aJYJIb8Ja5nvnGQobCzlwkf7bBa77ha7AIG8ede/dica3ldsTFn7ZZms
	 y3GsQs0FN/ZPbzr3Qt3HUQZHUqA2/WGhdkCm+JoFeMjCwTvAHmbQ/CoUztKSdh5bP8HcB
	 xLA1CXkdfCO381HzXocxnHnx0zz5BjKfwsEouF0F3o5lI4bMQ0DEqowEt3DSvl9pOdshG
	 P7uCIxlzboFX7XFxnr8q9d9hMvrQjwwbA/zpGy32rn5wbk7I+TlRVdaC0K0L77MG1OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551029;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Tym80FtvX4ANHnR/9BGpVyiyAmd/aVhW0B4zkzYbxXQ=;
	b=CONfG93wWqcdKT8uEGWtbpm3ZrTLaFtsiSU2FGCmM7Ib8e88ikmE5hHK4/ighx9j+OqX
	 LIb8++Ovwpiqfo2kobXbPKEHHjoJTS0ZbFtfOa9GduVuhoozd8KXP5c3OBxVQGaoZnBA+
	 uqmmcA8eOLtm5KtceHN9v+2S42urqIX5bDE/Y2mwR/SdSOse9Wv2NcFWDJ4Vyc9bb16F1
	 fW6SvQ2/f+fVsH/6wj74d2pz//IYACblPwh8JMr4X2uq1iRBVwY4tugafPTf5kFU0UQTJ
	 UwQAHb2mrf4phY3uReHUqxanqHroo//ZCpQz8Y0NJi9CeOnw2xBOmP2+JwSv137sP5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFCUXw8t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CC0606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFCUXw8t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE6611F000DA;
	Thu, 17 Dec 2026 23:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551029;
	bh=Tym80FtvX4ANHnR/9BGpVyiyAmd/aVhW0B4zkzYbxXQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aFCUXw8tcImb2yzDtaqe2JeSrvwYBdOcxgOEg7RBlWFm2khM5Pke1XA4mrYftlEs/
	 wHITugo5gJIUJi+01BHAXwAOiG/ukjRBqDQ3g2EGOIsqShDETh1o9x1cAhI6luVzKF
	 D7lWvY0k4eJVlg70VlybLPIIZTovxaEHL+1cEwGKdAJZpyz1zCWuqfMBZaH9uYnrCg
	 3r/DIFcirWJjbwfF625n32R8gz4P9FuNer+U/TNYxtktQEwNWkeSh4seFIvNnoGxJ9
	 iZWSv2EJYOrpdAFWWXAdpiqJxjnz7GnCSzDFpz1NlIOo95Lplc3Yl9IT7ulINECqlk
	 LY/YBdKtDQe6g==
Message-ID: <sashiko-outbox-276403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 08/36] selftests/bpf: Add verifier negative
 tests for BPF OOM ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "Lian
 Wang" <lianux.mm@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "David
 Rientjes" <rientjes@google.com>, "Suren Baghdasaryan" <surenb@google.com>, "Josh
 Don" <joshdon@google.com>, "Sweet Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi
 Zhou" <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Chris
 Down" <chris@chrisdown.name>, "Peter Zijlstra" <peterz@infradead.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Ingo Molnar" <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <79a103dd95cdd12a44f1eb0ff16e9f4eab2c5606.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <79a103dd95cdd12a44f1eb0ff16e9f4eab2c5606.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:43:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: fold test_oom_neg() into existing
  prog_tests/test_oom.c
--

commit ae64dcdbf4aa19e0bb3ebf84da8ae1aaab33b93b
Author: Ben Gardon <bgardon@google.com>

selftests/bpf: Add verifier negative tests for BPF OOM ops

This commit adds verifier negative selftests checking that
bpf_oom_kill_process() is rejected from syscall and dummy struct_ops
programs, and that non-allowlisted and dual-mode sleepable kfuncs are
rejected from bpf_oom_ops callbacks.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c b/tool=
s/testing/selftests/bpf/prog_tests/test_oom_neg.c
> new file mode 100644
> index 0000000000000..51390d08d17d4
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
> @@ -0,0 +1,14 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include <test_progs.h>
> +#include "test_oom_fail_syscall.skel.h"
> +#include "test_oom_fail_dummy_ops.skel.h"
> +#include "test_oom_fail_ops_sleepable.skel.h"
> +#include "test_oom_fail_ops_dual_mode.skel.h"
> +
> +void test_oom_neg(void)
> +{
> +	RUN_TESTS(test_oom_fail_syscall);
> +	RUN_TESTS(test_oom_fail_dummy_ops);
> +	RUN_TESTS(test_oom_fail_ops_sleepable);
> +	RUN_TESTS(test_oom_fail_ops_dual_mode);
> +}

[Severity: Low]
Could test_oom_neg() live in the existing prog_tests/test_oom.c instead of
a separate standalone file?

tools/testing/selftests/bpf/Makefile discovers both test_*() and
serial_test_*() entry points from the same file, so placing test_oom_neg()
alongside serial_test_oom() keeps the BPF OOM test runners together while
still allowing test_oom_neg to run in parallel under test_progs -j.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D8
