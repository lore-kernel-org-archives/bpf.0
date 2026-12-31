Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730131;
	b=LEjm/0G/8dDWUqmaOd92kOE8zmuwpH2R7pWQc2PJ+4DK8JkPWWEQmSu9+sC1xu3sufOf
	 hN/4txdpZxSuRzWuOvakwjVis6BpTRecFYoLbOPjVNoAG1Lb6NCNijKJU/vKGSaR0hp8I
	 Qe9spWGhPnmQYA1C8ZdojVe9/BXHaOQjpohamrmOWTDXy6VnlzUXsOZ9mDWV3h3XLqdF1
	 KoPGRLkOOsthrR+0QHqMS6jgXY2KeWyAGQFgh3dUCAqoc2Ck7sBQJq0IrnwLVo8paV6pW
	 xlT2FH55Ngx4VUKmtN00cwohA2MZnK2kj78p+Go1tL9ne8E8zg4am0ShlBfDDm08xLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730131;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XMsJYUAaz8n0u8ZItGv68pNUjRaVLDG9Nqprj0XJ94U=;
	b=Kb2/jKYE4t/5FxH0o/1rBiFIlFlILzwhVoYp0hebdcKYgvbCU7VePFktEdYfPcSomXMO
	 KMKVA0y297diX3taKlGkfs70nmKLusWxCBRMU65kUJgnHN/en/jWGwX5TfrRQO18g9urY
	 VySroy859ZzURhgra4A9hODoZLsEuLEVSBwkbitrMFb1mcGbHw/eTMVk/VMNU93CG1XoO
	 p+ymEGQ8XtXXfnGXk3+qd2411I4jjnBAz5DCy89RAAFPWlO4jYxbuQnxJHoxRTFEI+GKw
	 gxo68aqDXwVL/bOmj6XqvRPrK4IkRCNb4ZZ38PdvUA/YOKHsXXeF/XXO2Of1YMpJoJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=bvDSKRD9;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B352606A31F;
	Thu, 31 Dec 2026 15:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B352606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=bvDSKRD9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798730127;
	bh=jarnybis8xzhwhJondwYWwkjRvCn6WMvRy7dbmSbC54=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bvDSKRD9sdVMTpcGQTDYxnL1Pzg3LrlPdp/1Ox5Tjso/VvfKepU8jsHvAcPVDEiKe
	 /cmmt2Ma0Nb93LtXulIdOoZ3ItM73J6tULZ+Y7imN2ITMnBE7cQAxlbr42aft/r1Z4
	 NSNKs0C64Ng+jGAhfU97qX1Dsm0bCUPodhqrduWg=
Date: Thu, 31 Dec 2026 16:15:27 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Sasha Levin <sashal@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Alexei Starovoitov <ast@kernel.org>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Petr Pavlu <petr.pavlu@suse.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, linux-kbuild@vger.kernel.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] kbuild: Relink modules when scripts/gen-btf.sh
 changes
Message-ID: <7154c905-0fe2-4c94-bc7c-a611930b9cc3@message-id.t-8ch.de>
References: <20261231143605.2207987-1-sashal@kernel.org>
 <20261231143605.2207987-2-sashal@kernel.org>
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
In-Reply-To: <20261231143605.2207987-2-sashal@kernel.org>

On 2026-12-31 09:36:05-0500, Sasha Levin wrote:
> scripts/gen-btf.sh generates the BTF of a module, but it is not a
> prerequisite of the module. A full build does not show this: vmlinux
> depends on the script, and the modules depend on vmlinux. An external
> module, or a module that is built as a single target, keeps the BTF that
> an older version of the script generated:

Does it matter for external modules? The vmlinux dependency is missing
in that case, too.

>   $ touch scripts/gen-btf.sh
>   $ make V=2 M=<dir>
>   $ make V=2 lib/tests/lineinfo_kunit_test.ko
> 
> Neither command links the module again.
> 
> Add the script to the prerequisites of a module if module BTF is enabled,
> and only if the script is there. A tree for external modules that has no
> vmlinux never runs it and may come without it. With a prerequisite that
> does not exist, make fails to link a new module there, and leaves an
> existing one as it is without an error.

Do you have an example where it is missing?
At least install-extmod-build installs it unconditionally.
IMO it would be nicer to drop the wildcard().

> Reported-by: Petr Pavlu <petr.pavlu@suse.com>
> Closes: https://lore.kernel.org/all/0eaf9ad0-4add-4bd5-a652-acc454029f6a@suse.com/
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> 
>  scripts/Makefile.modfinal | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/scripts/Makefile.modfinal b/scripts/Makefile.modfinal
> index e1692fe94c175..28aaee54b2bf4 100644
> --- a/scripts/Makefile.modfinal
> +++ b/scripts/Makefile.modfinal
> @@ -117,7 +117,7 @@ lineinfo_ldflags_last = $(filter --be8 --build-id --build-id=%,		\
>  endif
>  
>  # Re-generate module BTFs if either module's .ko or vmlinux changed
> -%.ko: %.o %.mod.o .module-common.o $(objtree)/scripts/module.lds $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(KBUILD_BUILTIN),$(objtree)/vmlinux) $(and $(CONFIG_KALLSYMS_LINEINFO_MODULES),$(objtree)/scripts/gen_lineinfo $(srctree)/scripts/gen-mod-lineinfo.sh) FORCE
> +%.ko: %.o %.mod.o .module-common.o $(objtree)/scripts/module.lds $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(KBUILD_BUILTIN),$(objtree)/vmlinux) $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(wildcard $(srctree)/scripts/gen-btf.sh)) $(and $(CONFIG_KALLSYMS_LINEINFO_MODULES),$(objtree)/scripts/gen_lineinfo $(srctree)/scripts/gen-mod-lineinfo.sh) FORCE

This really should be split up...

>  	+$(call if_changed,ld_ko_o)
>  ifdef CONFIG_DEBUG_INFO_BTF_MODULES
>  	+$(if $(call if-changed-cond,ld_ko_o),$(call cmd,btf_ko))
> -- 
> 2.53.0
