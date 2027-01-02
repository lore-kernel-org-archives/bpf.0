Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898400;
	b=Dc9jiXqM24dMXy7n7ntRc/6fnDHqH06MYCZVH8yyeo99J/EXlx2S9RYNe0x9IatuxMlb
	 8+fDtL0u816PLPoYXzlgPcdykIwqhx1zk41TwgKyKrokxAGHq9FCNi2gc2gCcow+HWeBX
	 96qBXjCDoHqEfOZLsTNlwd4CcwPe9dpyB86w4ApXLwS1vluE0eSjJE5TYSwkHOuZc0TDc
	 OT2Kxf/RPjSwTpF6SjZRdG0sTExw1p983U8HN9oExb7oOr5y2df2uiwBsFWAE0X+nmV89
	 7mCfYa8wAi3s+zEIPGHdO5+dyv3bBmlwbJfrEi+Hec/XDVbvWt9h7AEJdubrwdl2Pbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898400;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=SBd/cOOR3WWPh90dAQuvqqFTT82slkuNOo/uXUE9x0E=;
	b=EW7Y7vq4M6vWhJ0cqDV3o21DmwHjQh+bZpp3YmKXrsZ8GZSzJkE+p/WEkQCx1Dk3RD2j
	 ikruoHMS0dXN1j2MPm8d87fHMwHYzenE7k3i3xVbDEeq9+mDIGt0jnlOUlH3uKBsFBsFh
	 XriZS+2IbsGVn20pEB0QNBRU8w+VI1yHZGQEvf4/I2TFjEhnIlzjBhAYrBEdvQr/AsdDe
	 U0UIenVzBdLjRp1J2hDaceC9KBKZ2I4pHNhpswENxBTOCDosWX+25Hlo+s+t1qb6oD/iK
	 v1rnRWw40+0RiHQK6rxPp9z+S01PO8MrnPGDekL3sJTOD/OSgLJwKRPaKVDkCDuRpBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=enPIQO4X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC7A606A31F;
	Sat,  2 Jan 2027 13:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=enPIQO4X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F5CB1F000CA;
	Sat,  2 Jan 2027 13:59:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798898399;
	bh=SBd/cOOR3WWPh90dAQuvqqFTT82slkuNOo/uXUE9x0E=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=enPIQO4XT1OMQQweUYekIrKUPhK4YeYABpnVRjalnkFK7cV+gchaJqjlX33+RTMMN
	 FjFDcCEkKAgu/lh4Ioy/ZgfYB6PuZEMKQUBEVNX47149dRC84+1+z/IebVbVhVrg33
	 voe99v/D86ijDv6G8ZkDMf7q+wDACGy7Nn1DX0cSh64T5nd7mezZOxBRdDMuwhp571
	 aDvArYLmeSAUuh4TvLuwqPmKEf6UDa4RHyKFjKKJWt2/yEKfQRjGpv7tu417xFhveh
	 FFv46QTtPW7kUNHtNuBxJ8Io/+0xXuvkB8Nn47Vd1fmFc5JkQJaZPF6F3bpYcHc9rp
	 3h5KwK/5WfRig==
Content-Type: multipart/mixed; boundary="===============2286274379580446278=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <5a62145595e473a370d80f5808bd79abd128228f77c0f2c3967b5aea369eb814@mail.kernel.org>
In-Reply-To: <20270102130601.362621-6-dongtai.guo@linux.dev>
References: <20270102130601.362621-6-dongtai.guo@linux.dev>
Subject: Re: [RFC PATCH bpf-next 5/7] resolve_btfids: Let a pattern mark a trap
From: bot+bpf-ci@kernel.org
To: dongtai.guo@linux.dev,chenhuacai@kernel.org,yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,vincent.mc.li@gmail.com,guodongtai@kylinos.cn,bpf@vger.kernel.org,loongarch@lists.linux.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  2 Jan 2027 13:59:58 +0000 (UTC)

--===============2286274379580446278==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> resolve_btfids: Let a pattern mark a trap

TL;DR: Commit message only: the changelog may describe the failure backwards.
Without trap detection, a WARN_ON() caller looks like one that handles the
error, not one that ignores it.

> resolve_btfids: Let a pattern mark a trap
>
> The scan takes BUG() and WARN() from MCInstrDesc::isTrap(). LLVM does
> not say isTrap() of the LoongArch break instruction, so a caller which
> checks an error with WARN_ON() looks like one which ignores it, and
> its callee keeps its errors.
>
> Let a TEXT_OTHER pattern say that an instruction is a trap if its
> first predicate holds, as the nop of such a pattern does. An arch can
> then name the break code of BUG() and WARN().
>
> Signed-off-by: George Guo <guodongtai@kylinos.cn>

The changelog seems to describe the failure backwards.  If the scan saw a
WARN_ON() caller as one that ignores the error, check_call_site() in
fmodret_calls.c would prune the callee with reason "ignored":

    if (!call->retval.used && !call->retval.returned)
        ctx.reason = "ignored";

and the callee would lose its errors rather than keep them.

What actually happens without trap detection looks different.  WARN_ON(err)
on LoongArch tests the return register with a conditional branch
(beqz/bnez a0), so walk_path() -> eval_cmp(w, &s, insn->uses, 0) sets
w->use->used = true.  The break is then not marked as a trap, so neither
trap_or_retry nor trap_on_error is set.  The caller therefore looks like
one that handles (tests) the error, no prune reason applies, and the
callee keeps its errors.

Could the sentence say the caller looks like one that handles the error
instead of one that ignores it?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/53303433461
--===============2286274379580446278==--
