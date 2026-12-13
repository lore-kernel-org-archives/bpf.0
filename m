Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157401;
	b=eufrJk7nq6bPRoj9GhbRF1WTCjqQCTP6TSizo67qHE9NnxTqF8vssa0hbuuTQ14e6+PJ
	 WQXPn2P2w8Nou9593OirgltsissBQ4ohqPLUHgr+XtEn1wr3oCg7YMpQ3pU3ruzmi6AUm
	 Grk7CGxW6sfUzQiVNpsRbPwrQShqr7inKuzrarduOoXpLKEzMyAY3AfcIIappYkalqi13
	 T0lnGwNFeTxTEDp8dRCaw+EYazCC7BXTTn6550gSt5RHSRc3MxHvcBnsDRRxmRd9tDi3o
	 76yBke+nhb2XsXfV/xYzmws27adhI0GsUzJsXoahMud8+p1zWeu/u90bsTSrE2AVoOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/mVcAe+1Wrqtvm51nINUOaip6Dldv+T4lpC0ILvOt2w=;
	b=Vc5wR+LtxGe2FkFxa7VUmgHAZsm2ZJu4LsU0Uo3v+dXMU2IgemLP9OnfW7PSO7l3oeUz
	 d29EcejzVvg9oHYhlRFzmiLR6OMjgzOM5z1mrtdkp9VyasHPVx3+wu1vqW6Nt1mTTUEKV
	 iamf2wTxLyCgrmI4BiCBvcY6kVzIU/FuHgPIF/3RtTb6qGLi7p5VPhiOxxRvaZsquop75
	 TeS/w1Jz1JHm4VCTgxTDiZ4ZxqAly0qNertJt9lXw8TWllJi8RKcT8xuu1dLiJsijzo4d
	 mQzcU7GGIjYDalNdJkW+JNUa8USgl63YNe5HOXJzLtsJSw83E4/mGBlh3P0Qkynz2OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cTbqX+/S";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5FE606A687
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 10:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F5FE606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cTbqX+/S
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1674781f8f.2
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 02:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797157397; x=1797762197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/mVcAe+1Wrqtvm51nINUOaip6Dldv+T4lpC0ILvOt2w=;
        b=cTbqX+/SpmGd2LOsbeY3hf/JhA1PpPJuyHfpQybuaSdQcxHS5mxBK8eD8gXb720dfO
         /zIoem0Hbu5XKXoQVrX7+Of27hqMJC9w2oTNg86UZ1nlFg35yOLiAqQETjANff+2ajFg
         PXf/z4jIpuX0goQhjaIhXWl8E4kOHOgX3MYXDT0PWlnmwgSH7vECeCKU94DVSKa0p+Gb
         7os/AAZqRjopWiNpkZeivwqDYPF8ZOa81ix2L4/2+dr8xPz8bukoElMcaRuRRqZsI+6D
         QgHirX6JGznuVUR4fkB/nFBfn5VpdCWnc05rZfeXqGyY3v4SsUPsWxbKptFXZh0vAhF/
         UUOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157397; x=1797762197;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/mVcAe+1Wrqtvm51nINUOaip6Dldv+T4lpC0ILvOt2w=;
        b=NBp7OJnOeytCj+WA07C1NisdtLRnH7AyR/dif5xY9iTeq0qrg8sZzUgjKbk4bGhcZY
         oz2SuQbQMyfSUy9lCyInAt/D7H4IIr20QFeq6i0SVaf6Zc7LjHeYHOMDDnLOUnldMa1H
         R8nrfBgsyI/zHZiP9eIHy1MARTfAobIRPta9CvFZo+Uf/rMxUwIqr4ia0xLRucPbjLkO
         7wXpUK4pdshoEw3PwrjilqYljp3kJDehOv12Ts3msS20TpiuGHshU0ewX4mwsuctJsYM
         KLtwxhd78VttEQNQDp2EKhYR1cXKpne3pBxZsnvmYgIcGIT6C0jWqvhVcOnRziojPLAM
         jycA==
X-Forwarded-Encrypted: i=1; AL+hErHTR1Y0Wq6xtjCdgkTnh0g/ww7jwO585mIdut9QhbN6AuLOyN0mccglyKwl7NBV+lB3dSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKknuhNFvuhwiLoL9vq0g+0n3cCSw9Do3A/u4kDWdWk05hfIKT
	jO3mSr/HQoK5pXghaeOeRjw3EpUElwtK/x5Ouum9fruwahhzvCRZ19gy
X-Gm-Gg: AZFdTZez8tXew63MQEHfexP+vbAJupUZwwzwVw7ewqQyeW1AYE6yRgIgdEXPBa2adgr
	uH5vSbe+NkyCc7WRNZmnTDBUscTzPlOSsjpJ0HDYV398aTgmHq7ijt/kKYG/ssUrAqUSdHbC//s
	0I0Y1Ur8rqAzPS5x2rwfCVRPZB1GNbV1QY63yDw+Z6+P1gJMUsvaOsbpK8zsrUxT0SF5hUaJszF
	17m7sbTwY9JNODmHkKDSwQO/ZkYypdGRl7WTRbkEAcbAprkXjUqwv7y2Vflms6o8/gndOYAXWXi
	/tVeI4Zxoo/WgrcPGpWeakm1C6ZhZiYqBqqYyCkUkxQXobz4lMwGFXoR1hd/CfamKZ25VJiow/U
	bjaynKIlDMkvNcul60wolikbmuJXfEmMokNZpuSU2U0tdK9xcJ6jmcIK59FShv6XNV9UIDVKuqD
	+vOEfTFj9s4qwuOdbaszWilXpG3CsCSgC9fQktvy6IRS7i7Ycc4Mqw5fyVUu+U0dpIHkC7vA2LW
	lfs5WZGloiPbjKcUVc4IFS7HKxinj8ED6uEWP9qHFoC+NcqcWgVhsrma3LLb5N2py8/eZiiOb2W
	WfRPG34I+jtuqdWzWCONs9opldlICycPr/2iVz5w6o0PzmlhfBqs2z9a2AJhRZcIccSLWoPyBQf
	vSiz5zQQijiw=
X-Received: by 2002:a05:6000:1a86:b0:4a6:9f2f:4153 with SMTP id ffacd0b85a97d-4e4e23bf784mr6033916f8f.1.1797157397285;
        Sun, 13 Dec 2026 02:23:17 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261738sm3016075f8f.52.2026.12.13.02.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:23:16 -0800 (PST)
Date: Sun, 13 Dec 2026 10:23:15 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Zhengyi Zhang via B4 Relay
 <devnull+zhang.zhengyi.b1.s.mail.nagoya-u.ac.jp@kernel.org>
Cc: zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp, Masami Hiramatsu
 <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Peter Zijlstra
 <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin"
 <hpa@zytor.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil
 Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>,
 Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/2] uprobes/x86: Emulate ENDBR as NOP
Message-ID: <20261213102315.73cf36b3@pumpkin>
In-Reply-To: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp>
References: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 08:02:18 +0900
Zhengyi Zhang via B4 Relay <devnull+zhang.zhengyi.b1.s.mail.nagoya-u.ac.jp@kernel.org> wrote:

> On distributions that build user space with -fcf-protection (Fedora,
> Ubuntu), almost every function starts with ENDBR64, so a uprobe on a
> function entry single-steps ENDBR64 out of line on every hit. Commit
> e7ed9d9bd037 ("uprobes/x86: Emulate push insns for uprobe on x86")
> emulated push because it was the typical first instruction of a
> function; with ENDBR64 in front, that emulation no longer applies at
> function entries. The uprobe trigger benchmarks do not show the cost,
> because their targets are built with __nocf_check since commit
> af8d27bf15c8 ("selftests/bpf: Mark uprobe trigger functions with
> nocf_check attribute").

Did you consider detecting the ENDBR when adding the uprobe itself?
If there put the actual trap on the following instruction.
That ought to be a lot simpler and will work if/when the kernel supports
user space IBT.

I guess Fedora wants anything it builds to still work if/when the kernel
supports userspace IBT.

David

> 
> Patch 1 emulates ENDBR64 and ENDBR32 like a NOP. This is valid as long
> as the kernel does not support indirect branch tracking for user space;
> the comment in the patch says what has to change if it ever does.
> 
> Patch 2 adds uprobe-endbr and uretprobe-endbr to the trigger benchmarks.
> Patch 1 does not depend on it and can be applied on its own.
> 
> In a KVM guest on an i5-1240P host, uprobe-endbr goes from 0.38 to
> 3.15 M/s and uretprobe-endbr from 0.34 to 2.03 M/s, the same as the
> -nop targets; patch 1 has the table and a bare-metal comparison.
> 
> Other testing, in the same guest:
> - The uprobe-related BPF selftests (attach_probe, uprobe,
>   uprobe_autoattach, uprobe_multi_test, uprobe_syscall, uretprobe_stack,
>   usdt) pass on a lockdep kernel; uretprobe_shadow_stack is skipped
>   because the guest has no CET.
> - A tracefs uprobe on a function starting with ENDBR32 in a 32-bit task,
>   and on one starting with ENDBR64 in a 64-bit task: 2.9-4.6 and
>   2.7-4.5 us per probed call before, 0.42-0.64 and 0.38-0.40 us after.
>   Every hit is counted, and every call, direct or through a function
>   pointer, returns the right value.
> Not tested: the patched kernel on bare metal.
> 
> Of the FUNC symbols in the Ubuntu 24.04 and Fedora 42 base images, 100%
> and 98.6% start with ENDBR64.
> 
> An AI assistant (Claude Opus 5.5) drafted the patches and changelogs and
> ran the tests; I reviewed and revised everything.
> 
> Based on tip/perf/core (9ab83cacdf).
> 
> ---
> Zhengyi Zhang (2):
>       uprobes/x86: Emulate ENDBR as NOP
>       selftests/bpf: Add uprobe trigger benchmarks on ENDBR64
> 
>  arch/x86/kernel/uprobes.c                          | 30 +++++++++++++++++++++-
>  tools/testing/selftests/bpf/bench.c                |  4 +++
>  tools/testing/selftests/bpf/benchs/bench_trigger.c | 30 ++++++++++++++++++++++
>  .../selftests/bpf/benchs/run_bench_uprobes.sh      |  3 ++-
>  4 files changed, 65 insertions(+), 2 deletions(-)
> ---
> base-commit: 9ab83cacdf4ce4e00c2240dd2e748166f6132b89
> change-id: 20261213-uprobe-endbr-6232f24e0596
> 
> Best regards,

