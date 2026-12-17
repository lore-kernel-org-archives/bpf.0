Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530608;
	b=AkzOTSIQWwe1/YyqhsqxHFFuXcDLC4VEka19TnAGduqp5rh0O3VGBSPP1mWGEbxkLADm
	 V+EwjaFoR5hdfSYI8LaV8f8ZbGXu9OIylcG1iqV789iCrGvxFUOy6FTt1pYDDulIEr73+
	 yzagEhvqR2d5nFDVp7fScUPwIpU9n+sPd6ruH6EfV8Mo9npNAhYx3qLxBc+g1RID6Z+Pn
	 83/hiOpw1rrCme0CxdSgR2fOm4NNuAOzVqxSvbwfp2d0awwI8D8vtAkyIaBZApUZQCmGw
	 nYE9VW00QirRNxvGVmHVlgm9cnv+PwwVt1VrgOHQ6nLBZOAg78eFG0evQ+1kkU9bDOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530608;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=5P/fyTrOHFfm11vJAvGzhQS/llaQuFM/ygkbYZnqwdM=;
	b=BUVRTOVdCUFi+0MBtB4aErvekJE7lN2+eeI1yc0kmqATaR0yHrx5Ive8bDB7P9TT5gXY
	 hdPxM5qIGH8ZlKjGhhtzmUceZHM4mzlcWuUQ2VNnzPxpKKpQySPrOlvkiqGIT5iq+4c2Z
	 wUHFjk9JQFWr7f2XmSmNBIglIzuYEfmV9dQzISymwqRvz/2A+GPUcOqRp7GTqcA2zyeiB
	 W/V3Fg9ruE2BpVI3d5BFGIf/kCQCpVJrhKgBs0hgarM9diX9hxlJdjEsTvywfpI4B2Syd
	 9UoJCJN2J46PSl1Fxv7Mx5O2AoP0E+eWFnq1xGXLWRXWIi//vOGoZWyHfjDYUYzeeHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4YZyrNN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B37606A68A
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4YZyrNN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FD391F000DA;
	Thu, 17 Dec 2026 18:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530607;
	bh=5P/fyTrOHFfm11vJAvGzhQS/llaQuFM/ygkbYZnqwdM=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=b4YZyrNNU/tJd8bH6I0cVRuWePhpS34VQMwKiCAuvoSCJnxaOcuvfz0FUY/cECu7O
	 I2bwK/nTsEDMAnNwWPGMAwFYhOzHBJbAx3lXh+dL+xwOYQZS9aqnlcTjKaq7qdpOPm
	 UNMbqUJ8fVtcHva0MR1ikw6lWse1WzgEjyRX0SLTNSY/c6QlEWEez3KVNjVOwVp8Zt
	 B6LqodcTNGpGVjYeeepDlalx6FBm5MlWM535/X5JrP30GOk/2c0ZLzCgO06nVKdyXX
	 gZ5QM7mJPYlrK/WHQNKDj0EtBXr0XcJh9bYaUfSgemSZ6pPl3N7Z7nGJclx4KummtQ
	 3U4oisOzELVoA==
Content-Type: multipart/mixed; boundary="===============3699817999988153368=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <28ea3e70f2005e645c474871d465c1497f9bac36270fbf38aea9c8630de4e3f1@mail.kernel.org>
In-Reply-To: <834bd009a69d28ed69a49fbc0de8064242d08079.1797527075.git.memxor@gmail.com>
References: <834bd009a69d28ed69a49fbc0de8064242d08079.1797527075.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 26/36] bpf: Cancel the program on a fault in a typed arena object
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 18:03:26 +0000 (UTC)

--===============3699817999988153368==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Cancel the program on a fault in a typed arena object

TL;DR: Nit only: the x86 JIT comment says all _index emitters accept index_reg
-1, but emit_st_index() and emit_atomic_rmw_index() don't. Current callers are
fine; a future caller could encode a bad address.

> diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
> --- a/arch/x86/net/bpf_jit_comp.c
> +++ b/arch/x86/net/bpf_jit_comp.c

[ ... ]

> @@ -1460,10 +1460,19 @@ static void emit_ldsx(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, int off)
>  	*pprog = prog;
>  }
>  
> -static void emit_ldx_index(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, u32 index_reg, int off)
> +/*
> + * The _index emitters serve the accesses to arena. @index_reg is X86_REG_R12,
> + * the arena base, or -1 for a typed arena pointer, which is a kernel address.
> + */
> +static void emit_ldx_index(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, int index_reg, int off)

This isn't a bug, but the comment says "The _index emitters" accept -1, and
that is only true for some of them.

emit_ldx_index(), emit_ldsx_index() and emit_stx_index() gained the
"if (index_reg < 0)" fallback.  emit_st_index() and
emit_atomic_rmw_index() still take u32 index_reg and have no such path:

    static void emit_st_index(u8 **pprog, u32 size, u32 dst_reg, u32 index_reg, int off, int imm)
    static int emit_atomic_rmw_index(u8 **pprog, u32 atomic_op, u32 size, u32 dst_reg, u32 src_reg, u32 index_reg, int off)

do_jit() handles those two by branching on arena_idx < 0 and calling
emit_st() or emit_atomic_rmw() instead, so current callers are fine.

Could the comment name the three emitters that accept -1, or could
emit_st_index() and emit_atomic_rmw_index() get the same fallback?  A later
caller that follows the comment and passes -1 to either of them would feed
0xFFFFFFFF to add_3mod()/emit_insn_suffix_SIB() and encode a bad address.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50113659715
--===============3699817999988153368==--
