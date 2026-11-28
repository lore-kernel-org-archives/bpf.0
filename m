Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890775;
	b=pHkKm/8Vo62EZJMOJ2cwgf182BU6HRp7aYvn85V/60xuDFY1CUIgetaXY5NVwpUCxJS5
	 geTgKNMtmREPxLZzx3LSJQs5lZSNH7YIjH6lg9RpU/b7+zSItB/nWmW0f/bOgvVUV8Bwy
	 iMBKxlp1Llors5SajxxouM4jFg4BoPCDzq06bB9LAoaH+E0BTfxivqwvfxGJxU6Rftr/O
	 tt7Cke7cjbMRgi69Egl1OtCGBziXUBBgW2Rutp577+MF6xx/mRidEEpuT0o8rJGNcN6at
	 8CyRR+XHEBU+zG6jqOz6OizcYGAjDpJj5fVNgHg1PKpiUItLIdOXO+2v0kDVwzsLxKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890775;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=FaKITxAsChNr2XlgpY3zlucxfhY/r+3HGq/HlfYEsjA=;
	b=qaIdYKegjeoqCAiVuE0EIElxfJCMFdjuTHxn6hwVsBsBenpPHeuCJP3tp46U7aOOWLcM
	 UA1PZqL1KLX3oNgqWpR/W42Qg6ikdUGv3k+8ax+NLyImhpBpNDV4lxUQO1yDQdCE8+trW
	 4Ikh1Nnc6c62EDvwpNyE0eMEnRBPAcF+gRAUZmyI5rrdYJp1M1hilO3Sc8aanfIs1HaiS
	 XNM0AiznA2qGSQGa7ptGIlo8l05yJ8np2F08KuIj1jsGegQYm0xeh8XWzK3yGG02tWMwu
	 QNVWJvbI6YITMDoK8Logquw2+ZlytWuvcQRxr+FsbonfOBJtiZmWF2KMl/epZkmbvNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K08xXFiu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131EB606A31C
	for <bpf@vger.kernel.org>; Sat, 28 Nov 2026 18:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K08xXFiu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 005951F000C1;
	Sat, 28 Nov 2026 18:32:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795890774;
	bh=FaKITxAsChNr2XlgpY3zlucxfhY/r+3HGq/HlfYEsjA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=K08xXFiuZp1sYCC/01ujIucMybQlHkiDCRop3bi2dbrxY6ApsoCapAX191Ubxwdjo
	 Mh3oyITHIjO40hMnbnjYAAgpjXcLqKi5HZeSm2QDjT4k4u2RRWFNT9OX9JcdJyRQng
	 HEHYZmAV6UL69/H1XDew7F6zXIHgoq2jEPUvjzlLmPfojKbEmJZ9hDTOnyo7BYelIz
	 SvygBGjLGAI8eYw95PH/4U5EFB8Kohrj4VNZpgei2PnLA4Lhn3yrirtmrUsRl9TkVU
	 N5Cw9fP/UFGQwHiQf3RwSGpKQthEcbtEiyDcmSIFnKKILRNsQQNwqJ3CfmSeiu7h4I
	 cZOYcWMdQM5uQ==
Message-ID: <d0ad1f7a-28b2-4c10-9c5e-57fe2df585ba@kernel.org>
Date: Sat, 28 Nov 2026 19:32:49 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] powerpc32/bpf: don't fold MOV into instructions that
 use dst_reg
To: Lukas Stockner <lukas@lukasstockner.de>,
 Hari Bathini <hbathini@linux.ibm.com>, bpf@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org
Cc: Naveen N Rao <naveen@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>
References: <20261122194205.218543-1-lukas@lukasstockner.de>
 <20261122194205.218543-5-lukas@lukasstockner.de>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261122194205.218543-5-lukas@lukasstockner.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 22/11/2026 à 20:42, Lukas Stockner a écrit :
> [Vous ne recevez pas souvent de courriers de lukas@lukasstockner.de. Découvrez pourquoi ceci est important à https://aka.ms/LearnAboutSenderIdentification ]
> 
> The PPC32 eBPF JIT folds MOVs followed by an ALU operation to the same
> destination into 3-operand PPC instructions by dropping the MOV and
> reusing its source as the second operand for the second instruction.
> 
> That is wrong when the second instruction also uses the destination
> register as its source, since the MOV that would have assigned it
> is dropped, so the folded instruction will end up using the previous
> content of the register.
> 
> For example, "r2 = r1; r2 += r2" gets folded to "r2 = r1 + r2", while
> the correct result would be 2 * r1.

You exemple is "r2 = r1; r2 = r2 + r2", it should become "r2 = r1 + r1".

I think you should do that instead:

diff --git a/arch/powerpc/net/bpf_jit_comp32.c 
b/arch/powerpc/net/bpf_jit_comp32.c
index bfdc50740da8..a2ec60f2f5da 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -355,6 +355,10 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 
*image, u32 *fimage, struct code
  		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1) {
  			src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
  			src2_reg_h = src2_reg - 1;
+			if (src_reg == dst_reg) {
+				src_reg = src2_reg;
+				src_reg_h = src2_reg_h;
+			}
  			ctx->idx = addrs[i - 1] / 4;
  		}


> 
> In particular, this also happens for zero-extension MOVs inserted by the
> verifier, where "r2 = r1; w2 = w2" becomes just "w2 = w2", so the actual
> assignment is skipped.

What is w2 ?

Are you talking about the zero extension added by commit 8ecf3c1dab1c 
("powerpc/bpf/32: Fix failing test_bpf tests") ? Maybe I missed 
something in that commit which was after commit 19daf0aef84f.

Or you are just talking about the /* special mov32 for zext */ ? This 
one is normally skipped by insn[i - 1].imm != 1

> 
> Fixes: 19daf0aef84f ("powerpc/bpf/32: perform three operands ALU operations")
> Signed-off-by: Lukas Stockner <lukas@lukasstockner.de>
> ---
>   arch/powerpc/net/bpf_jit_comp32.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
> index 7414e350d2d4..3ba50d6696a2 100644
> --- a/arch/powerpc/net/bpf_jit_comp32.c
> +++ b/arch/powerpc/net/bpf_jit_comp32.c
> @@ -367,7 +367,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
>                  if (i && (BPF_CLASS(code) == BPF_ALU64 || BPF_CLASS(code) == BPF_ALU) &&
>                      (BPF_CLASS(prevcode) == BPF_ALU64 || BPF_CLASS(prevcode) == BPF_ALU) &&
>                      BPF_OP(prevcode) == BPF_MOV && BPF_SRC(prevcode) == BPF_X &&
> -                   insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1) {
> +                   insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1 &&
> +                   !(BPF_SRC(code) == BPF_X && insn[i].src_reg == insn[i].dst_reg)) {
>                          src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
>                          src2_reg_h = src2_reg - 1;
>                          ctx->idx = addrs[i - 1] / 4;

What about that instead:

diff --git a/arch/powerpc/net/bpf_jit_comp32.c 
b/arch/powerpc/net/bpf_jit_comp32.c
index bfdc50740da8..842498efa414 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -352,9 +352,14 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 
*image, u32 *fimage, struct code
  		if (i && (BPF_CLASS(code) == BPF_ALU64 || BPF_CLASS(code) == BPF_ALU) &&
  		    (BPF_CLASS(prevcode) == BPF_ALU64 || BPF_CLASS(prevcode) == 
BPF_ALU) &&
  		    BPF_OP(prevcode) == BPF_MOV && BPF_SRC(prevcode) == BPF_X &&
-		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1) {
+		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1 &&
+		    !insn[i - 1].off) {
  			src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
  			src2_reg_h = src2_reg - 1;
+			if (src_reg == dst_reg) {
+				src_reg = src2_reg;
+				src_reg_h = src2_reg_h;
+			}
  			ctx->idx = addrs[i - 1] / 4;
  		}


