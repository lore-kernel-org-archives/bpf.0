Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534087;
	b=S6Ighzkl6LfsLXCW9dzOy7g1fwWp0+VVwAmXD3VKH1cbIR/NKbmoRuTo6/Pg54Vyv0Jd
	 awD1jPxI0f+0WQQnx3NJm6sVFz5Nyql50r5puVlh+wfzoBRQZWG00a9eMosWofmsGGo72
	 hvolNGPDEKmoNWsG8TdiBwMH4z6ZoHdy9sMaaeTlzpRrrgikW01HRqnPBzDBklrcCT1iJ
	 TJmCeYgW7/cNlckVZAOG0wx6dZNAPsDg78lx6rFbNUk5TQdXNRxLpJ+7thBnZJ6PGAGnI
	 a0xr8VmknafcSiKSvQ4tlgwY3hWgp9VpDWPn3GQzWSXFfF83n3ubfGdyRLMe3oHwfpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534087;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QPFOmEGGV1IaoMa471D149bsVlSsiN9yJDMCUiRvhF0=;
	b=uXIJ0tBNjXS9EB6/G1KgdhzrxCqxlYopVG1/L2DfD0utxoA0uFhxcFF/Ofoo860OS5kj
	 DmtBQyuvmV32hNptX5iWa22gn7EqOpqqf4gBo87LX/h/M0kDmoaR2nY186zTlFLwOfupZ
	 zs6jaj/qRJfqKMIZoAv33UX8deGOLZJJQUwBnZslq4oPOBZi38MfGfAhQ9IQHYQcUbdKr
	 YH5KtRLFHqURvWpa2054AtvvoMiaZ/RsFbuUc2oGqtbzP//PhFqvP27f7dQZ0nrS395Fi
	 xfJzOBM1wPqEEQLpMvA9sF6ZdwR11h04Cglnm4GPsLxU71/iygHqvjvdO2kixnEaHPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WXcegLCh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1BD606A33D;
	Thu, 17 Dec 2026 19:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WXcegLCh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1D081F000D9;
	Thu, 17 Dec 2026 19:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534087;
	bh=QPFOmEGGV1IaoMa471D149bsVlSsiN9yJDMCUiRvhF0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WXcegLChSVToQ7reLyFmdMbD3M6ml6qFJuOq9ptmG4mo9ebd1yUyBWCzT0Yze9U1r
	 /8nCbf/AID9cz3GjS26CRFmA8FiFMAczFAnfZO/EDPLPsSg4vTv3/D8XoTyW/e09Gp
	 c/QFsQrIxkEu6KSWLQxP7A+gPzJlRciCrQ1GAGsZWOE77SumcbgXlmJiVt8UGJKTlW
	 DpGcUuUKrYyDPIXmN+bza+qRb5ywdW3RNowxeit1ECBBAFEJkdIR0D1xBxqvUtZqp3
	 zL2kNa6YSoVoa+OpR6ZxsrrlNkMQUBn4QODrJO1BJGqEnDkCHkcQx7ncwOJc/GWnj6
	 ylMMAjxTg5J7A==
Date: Thu, 17 Dec 2026 12:01:21 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: chenhuacai@kernel.org
Cc: dongtai.guo@linux.dev, yangtiezhu@loongson.cn, hengqi.chen@gmail.com,
	guodongtai@kylinos.cn, bpf@vger.kernel.org,
	loongarch@lists.linux.dev, linux-kernel@vger.kernel.org,
	ast@kernel.org, memxor@gmail.com
Subject: Re: [PATCH v4 3/6] LoongArch: BPF: Add support for exceptions
Message-ID: <20261217190121.GA603259@ax162>
References: <20261201095106.468000-1-dongtai.guo@linux.dev>
 <20261201095106.468000-4-dongtai.guo@linux.dev>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201095106.468000-4-dongtai.guo@linux.dev>

Hi Huacai,

+ bpf folks from 0af9879da4c0 as an FYI

On Tue, Dec 01, 2026 at 01:51:03AM -0800, George Guo wrote:
> From: George Guo <guodongtai@kylinos.cn>
> 
> In order to implement JIT support for BPF exceptions, bpf_throw() needs
> to find the frame of the exception boundary program by walking the
> stack, and then call the exception callback with the stack pointer and
> frame pointer of that frame.
> 
> The stack walking is done by arch_bpf_stack_walk(), which was added by
> commit e7103e5e3bde ("LoongArch: BPF: Add arch_bpf_stack_walk()
> implementation") and only works with the ORC unwinder, so make
> bpf_jit_supports_exceptions() return true only if CONFIG_UNWINDER_ORC
> is enabled.
...
>  arch/loongarch/net/bpf_jit.c | 82 +++++++++++++++++++++++++++++++++---
>  1 file changed, 76 insertions(+), 6 deletions(-)
> 
> diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
> index eafa8e8d3e15..04b40558a859 100644
> --- a/arch/loongarch/net/bpf_jit.c
> +++ b/arch/loongarch/net/bpf_jit.c
> @@ -121,27 +121,45 @@ static void prepare_bpf_tail_call_cnt(struct jit_ctx *ctx, int *store_offset)
>   *                            +-------------------------+
>   *                            |           tcc_ptr       |
>   *                            +-------------------------+
> - *                            |           arena         |
> - *                            |         (optional)      |
> + *                            |   $s6 (arena/exception) |
> + *                            |        (optional)       |
> + *                            +-------------------------+
> + *                            |           $s7           |
> + *                            +-------------------------+
> + *                            |           $s8           |
> + *                            |   (exception, optional) |
>   *                            +-------------------------+ <--BPF_REG_FP
>   *                            |  prog->aux->stack_depth |
>   *                            |        (optional)       |
>   * current $sp -------------> +-------------------------+
>   *                                        low
>   *
> - * The area from $ra down to the optional arena slot is allocated on its own
> + * The area from $ra down to the optional $s8 slot is allocated on its own
>   * and addressed with small offsets from $sp or $fp. The BPF stack below
>   * it can be up to MAX_BPF_STACK_JIT bytes plus the may_goto slots, which
>   * do not fit the 12-bit immediate of addi.d, ld.d and st.d.
>   */
>  static int jit_save_area_size(const struct jit_ctx *ctx)
>  {
> +	const struct bpf_prog *prog = ctx->prog;
> +	/*
> +	 * Exception boundary and callback programs must agree on the frame
> +	 * layout: the callback reuses the boundary's frame to restore its
> +	 * callee-saved registers, so the s6, s7 and s8 slots are always
> +	 * reserved for them.
> +	 */
> +	const bool is_exception_prog = prog->aux->exception_boundary ||
> +				       prog->aux->exception_cb;

I think this change as commit 051542e6c760 ("LoongArch: BPF: Add support
for exceptions") in -next should be dropped/reverted, as it conflicts
with commit 0af9879da4c0 ("bpf: Remove the stack walk of bpf_throw()"),
which appears to make this patch unnecessary?

  arch/loongarch/net/bpf_jit.c: In function 'jit_save_area_size':
  arch/loongarch/net/bpf_jit.c:153:49: error: 'struct bpf_prog_aux' has no member named 'exception_boundary'
    153 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
        |                                                 ^~
  arch/loongarch/net/bpf_jit.c:153:82: error: 'struct bpf_prog_aux' has no member named 'exception_cb'
    153 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
        |                                                                                  ^~
  arch/loongarch/net/bpf_jit.c: In function 'build_prologue':
  arch/loongarch/net/bpf_jit.c:170:49: error: 'struct bpf_prog_aux' has no member named 'exception_boundary'
    170 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
        |                                                 ^~
  arch/loongarch/net/bpf_jit.c:170:82: error: 'struct bpf_prog_aux' has no member named 'exception_cb'
    170 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
        |                                                                                  ^~
  arch/loongarch/net/bpf_jit.c:193:22: error: 'struct bpf_prog_aux' has no member named 'exception_cb'
    193 |         if (prog->aux->exception_cb) {
        |                      ^~
  arch/loongarch/net/bpf_jit.c: In function '__build_epilogue':
  arch/loongarch/net/bpf_jit.c:292:49: error: 'struct bpf_prog_aux' has no member named 'exception_boundary'
    292 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
        |                                                 ^~
  arch/loongarch/net/bpf_jit.c:292:82: error: 'struct bpf_prog_aux' has no member named 'exception_cb'
    292 |         const bool is_exception_prog = prog->aux->exception_boundary || prog->aux->exception_cb;
        |                                                                                  ^~
  arch/loongarch/net/bpf_jit.c: At top level:
  arch/loongarch/net/bpf_jit.c:2821:6: warning: no previous prototype for 'bpf_jit_supports_exceptions' [-Wmissing-prototypes]
   2821 | bool bpf_jit_supports_exceptions(void)
        |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~
  make[6]: *** [scripts/Makefile.build:303: arch/loongarch/net/bpf_jit.o] Error 1

-- 
Cheers,
Nathan
