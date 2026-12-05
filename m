Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444312;
	b=ABGWlbJiGGrvvJIEonvAZ1ukbDX5nS7XXsNQ9PsB2qopLkrRMjmP4nX+NXuxScMn09Uu
	 IV/o8CF55egw1c29Zl1MLUis7ZB5O7GMwTuWIljfMSdWW+1mvy5nH3UWzYw3y+ynX5gm2
	 ALqX53piE1vVLGqGD+1kj/T8lKTMcWeO6HBwAiOJ+/R9RF7ZuhYtI6EUcRzprXG9fLp3z
	 /mu5kZogEhQTNYo4gVDSgPnlvQ9nsNU6q/EnmFR5l3Oh4sEeJsTFifKt9yevXwGnA2FpT
	 rlPmRNXiG1tNGAfsqT6x33KTmiz8brkBA0VZwm1Jc18aUV02MFt8iJtW/n7leCTzmHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444312;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=K65H86JEL62wDsGFLZXY9ZiKoeN2/lKAoBwB1blKbUY=;
	b=0pxEBNuYAQY7f6ZNbniefbz5k/XdEoc6DRqCsWDVqKb3vH3n8paibz5pu7rTvigTAgHa
	 LKKBD4hqzEXYWPO/eParbUQVpvxUywj7YTcZ/xk7gI99VvNCfkXs9fT+LUoAji2fEWULO
	 oAk776xoPzjn974rvgZRWbgUmvBwA1KP34UvbHEp77jtChC1Qf97hWWHdpWxOebk1zj4f
	 sh6rXdmJKs+WvGzM3WWDd0VabJQe7Q66x1P8zwypYTlS1oF6cRQg/jiJfX0nITAuQeq1d
	 JLJT5qBxLqXzUUeFh6CAvXBAe41LPbHO67rW36EFl/B4z7pdQIdIpVOk5E5u0ftoCmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrfKfZsG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23D2606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 04:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrfKfZsG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499FB1F0092B;
	Sat,  5 Dec 2026 04:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796444312;
	bh=K65H86JEL62wDsGFLZXY9ZiKoeN2/lKAoBwB1blKbUY=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=BrfKfZsG7RFSHM6woc6Q0unMEl0Dn8wqWrzQJ2BILZto7FKkRodSSTNU+8It3e1ol
	 oKMYXe2XNILESQkpw1mGq8+oORMErKq9Zw9oN0mqtQ6rdilzVoIIsklSNGxX/7k3UZ
	 +6E4paIl8u+zUmnFyDZvoAHHbvreXE2ZYTtie2luHYbafGpywSEtbYrq0Y7dak7IwV
	 IY/HVeVsWgVpmzD8+7UzlQ0xQd7aSU4iJO5jg151s1o4WI8peotL/4NaAPe9pHnex1
	 rCwFKp1lyxYiy57eUScY8ubNl2rsX8dJPn1bULTOiogNGlDihEmkhRjMSrw3WmVgzs
	 IQvYtLb9jpYAw==
Content-Type: multipart/mixed; boundary="===============1398556046230446424=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <55534aab688fb760eb456827536c9fe6c0f6d95f4b7c9aded91550070f169254@mail.kernel.org>
In-Reply-To: <20261205033801.1046411-6-alexei.starovoitov@gmail.com>
References: <20261205033801.1046411-6-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 5/7] bpf, arm64: Keep the state of may_goto in x24
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 04:18:31 +0000 (UTC)

--===============1398556046230446424==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, arm64: Keep the state of may_goto in x24

TL;DR: Nit only: call_needs_may_goto_fill() in the arm64 JIT appears identical
to the x86 helper from the previous patch; could it move to
include/linux/filter.h and be shared?

> diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
> --- a/arch/arm64/net/bpf_jit_comp.c
> +++ b/arch/arm64/net/bpf_jit_comp.c

[ ... ]

> +static bool call_needs_may_goto_fill(const struct bpf_prog *prog, const struct bpf_insn *call)
> +{
> +	return call > prog->insnsi && insn_is_may_goto_mov(call - 1) &&
> +	       call[-1].off == BPF_MAY_GOTO_SPILL_CALL;
> +}

This isn't a bug, but is call_needs_may_goto_fill() identical to the helper
of the same name added to arch/x86/net/bpf_jit_comp.c by the previous patch?

It only tests generic BPF insns against the BPF_MAY_GOTO_SPILL_CALL contract
documented in include/linux/filter.h, and the neighbouring predicates for that
contract, insn_is_may_goto_mov() and insn_is_jit_may_goto(), already live there
as static inlines.

Could it go into include/linux/filter.h next to insn_is_may_goto_mov(), so the
x86 and arm64 JITs share one definition?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47475675368
--===============1398556046230446424==--
