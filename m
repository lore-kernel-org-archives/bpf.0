Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498537;
	b=NA2ItUGljl2sWGmnUE0MrT0U5Auf7k5oePZnEPt+TGyFu8MN34oPYSeWaSUfRv0XZNdO
	 ppGPM8os8qz3Tu450js1KDP2vjRs6n65YUuE4WIoNzzBfLmpwEGg9+UR+022lqrfqZIcu
	 P7Ae388IMChok5EADbGhOrIys6YkTFBdZ+jHywdrqpcUIH7IIDCRNJW5nQnCxh+VYXgE5
	 +VjwbbvOE5Ma0j1W3Xl4IHwVNiZ6vvFAGy46hNdAYW3wr/FitqeXuzF3o48TPmC2yvMBV
	 LaQJADGTbshvU8J0heFh1QQ37RSCVxtSyKA3TvUHi0FaaKYAAAY0q1o00rL0+FgkK9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498537;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=RjCDJJzfB165MMmAFFVG8sb0EZxsC/wS+jFvOZDb+3U=;
	b=ytpMxtQnwa6k7I4J5SAaoOrcMxNWtPKzsFzzdYwx4KDHX3hVFk6HKM266fux/m6sB18C
	 Bz9rljG5cyajRz0TWvewCd4n+RBZqPgG5gvxQ1vnxbHCleceMKWqi/pSntMp7TFXMNdnl
	 lgBaUyzA00OzzzBf/k2bw5t890+FdW+T54aL6e5MghTO2R8R7AJc9HpBPcOgEKIhxxQoF
	 cUAPN3wX8E+cWDy8MPJ0uM//MZBheiTj/5rwh90K+5t5M7QXV2yYn+l3JQYbNejfKTfi6
	 MidBboZAsSB/cPoAz+/hxxYWLWQ6T86OIs2Ow+YZYEbDN9Dd0m9rWATDrqMCPHddwdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+pKsmWz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85F8606A68E;
	Mon, 28 Dec 2026 22:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+pKsmWz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A199F1F000D9;
	Mon, 28 Dec 2026 22:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798498537;
	bh=RjCDJJzfB165MMmAFFVG8sb0EZxsC/wS+jFvOZDb+3U=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=I+pKsmWzyEaxHJY42xn8+hCaevg7XGGHqTfTTlq1mBxV97nwtMdKx4E3EB+zg4Y4u
	 elo7/3X4b6gvJ2Q07Hx0V3OIPou9FZFpZGdJcwZPoMQPdwEMEfiiu1dg8MxDl7sz+t
	 VLf48lo+TMPnjNLmDRAiTcfr9m5A0nAIxdcYpBofRTEHR9rUBhn1PF/yUyPRbzcPMs
	 VhZK2frVpurGiOFF4xX4mCs32nkuf/UFTyHLOtfMaAgKkXl0e7CnrVpoX/g/8wIadN
	 EbS0zj5Knq38Xe9XrYpt12lBTxyHFfma/4gpaCYvqyV9lEQlr9Lyhx5HGQVIu3Fi2B
	 YB5vVwla+k4PQ==
Content-Type: multipart/mixed; boundary="===============7336091254886489896=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <e0d541cc336e95e9e958ed9805d5c26b3849e502e2e18d21914c1a7cd394defc@mail.kernel.org>
In-Reply-To: <20261228221547.711994-2-utkuerol71@gmail.com>
References: <20261228221547.711994-2-utkuerol71@gmail.com>
Subject: Re: [PATCH bpf 1/2] bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
From: bot+bpf-ci@kernel.org
To: utkuerol71@gmail.com,bpf@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,hbathini@linux.ibm.com,chleroy@kernel.org,naveen@kernel.org,maddy@linux.ibm.com,mpe@ellerman.id.au,npiggin@gmail.com,ritesh.list@gmail.com,sshegde@linux.ibm.com,utkuerol71@gmail.com,stable@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon, 28 Dec 2026 22:55:34 +0000 (UTC)

--===============7336091254886489896==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32

TL;DR: Commit message only: the patch looks correct, but the claim that the
merge could be re-added with three conditions is questionable, since some JIT
sequences (64-bit MUL by power of two, 16-bit BPF_END) read dst_reg directly.

> bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
>
> When an ALU instruction follows a register MOV to the same destination,
> the powerpc32 JIT drops the MOV and lets the ALU instruction read the
> source of the MOV directly. The check for this only looks at the opcodes
> and the destination registers, so it also merges when that changes the
> result. For the merge to be correct, all of these would have to hold:
>
>  - insn[i] is not a jump target. Otherwise a branch that skips the MOV
>    lands on the merged instruction and still uses the source of the MOV
>    instead of the current value of the destination.
>
>  - The source register of insn[i], if it has one, is not its destination
>    register. Otherwise it is read as an operand while it still holds the
>    value from before the dropped MOV.
>
>  - The MOV is not sign extending (insn[i - 1].off == 0). Otherwise the
>    sign extension is lost.
>
> None of them is checked. [ ... ]
>
> Remove the merge. This costs a register move in the cases where it was
> correct, but the JIT does not track jump targets, so keeping it would
> need new code that is harder to backport. It can be added back on top
> with the three conditions above. src2_reg is now always dst_reg, it is
> left in place to keep the fix small.

[ ... ]

This isn't a bug in the code, but the changelog says the merge "can be added
back on top with the three conditions above".  Are those three conditions
sufficient?

Some emission sequences in bpf_jit_build_body() read dst_reg directly
instead of src2_reg, so the old merge gave wrong results for them even when
all three conditions hold.

For example, ALU64 BPF_MUL by a power of two:

	} else if (imm > 0 && is_power_of_2(imm)) {
		imm = ilog2(imm);
		EMIT(PPC_RAW_RLWINM(dst_reg_h, src2_reg_h, imm, 0, 31 - imm));
		EMIT(PPC_RAW_RLWIMI(dst_reg_h, dst_reg, imm, 32 - imm, 31));
		EMIT(PPC_RAW_SLWI(dst_reg, src2_reg, imm));

The rlwimi reads the top bits of dst_reg, not src2_reg.  For the
straight-line sequence "r1 = r2; r1 *= 4" there is no jump target, the MUL K
has no source register, and the MOV has off == 0, so the old check would
still merge it.  The high word would then come out as
(r2_hi << 2) | (old_r1_lo >> 30) instead of (r2_hi << 2) | (r2_lo >> 30).

The same applies to BPF_END with BPF_FROM_LE and imm 16:

	case 16:
		/* Copy 16 bits to upper part */
		EMIT(PPC_RAW_RLWIMI(dst_reg, src2_reg, 16, 0, 15));
		/* Rotate 8 bits right & mask */
		EMIT(PPC_RAW_RLWINM(dst_reg, dst_reg, 24, 16, 31));

rlwimi keeps the low half of the old dst_reg.  With the merge,
"r1 = r2; r1 = le16 r1" gives ((r2 & 0xff) << 8) | ((old_r1 >> 8) & 0xff)
instead of the byte-swapped low half of r2.  BPF_END has no source register,
so all three conditions hold here too.

Removing the merge fixes these cases as well, so the patch itself looks
correct.  Could the changelog either add a fourth condition (the JIT
sequence for insn[i] must read only src2_reg/src2_reg_h, never
dst_reg/dst_reg_h, before writing them) or drop the sentence about adding
the merge back?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52400728433
--===============7336091254886489896==--
