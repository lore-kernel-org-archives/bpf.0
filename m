Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798887795;
	b=lC8MnsybpCH2jxrSNg41fRnRP3ZHF9p77InCTaRBzmXvRO89R5i0YZXL6QAZDrBjdtUA
	 sF3Sx+wqRdV+kpj8GS2adS+qU/0xYT3SQFnEmFRYuLMSROzPhZd2mGFrwM9o9HKZRfXgX
	 4yRQyjWwcUBrecB5ZWaUh1U1fsFuvdajanKcxso3/ru8TOsXdf9Tu/RS/mG5AgbuCHG2M
	 W2oqGKKOOMEQhSBR9SsH3JadhfZAPK0tFTqeDaXMSCPTG4EdMLfQ+CKbWhkZNVwgiW4Uq
	 IriMOV12JwguRNhSdAVJf2FMRsaU78v8xJGUcHcISyAFpwzvmxEeEHc9HoMTMHtwp8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887795;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=STQxhWqIEycYM/IOAAl78YxrPWgSJqLfjIujmwA6r0E=;
	b=HjHckAIxB5cRqMi1tNSqnPoYngZ8R6LICpImGSRpqqkBephyNMymKkWTQGEVubVB5A6n
	 t6AKSabJeJSRtOKobK26RldqkNCj4mDbJTd6NE8+cXrCmAHs+27VkffZSC/mg4ZrmrnbE
	 5TUJag3D5/bTCTyeFPeQgi/puBw4rw8HhgiwoEG2JucgCbfbEGndCcrv5LU/hMQ1wi6lQ
	 6eR3ZdMaEI1rCV3+r6x61vXXdToriF1u/KTjnUdV/L8xc9wcoDwf5AbO1kgMU6I7s71hu
	 2dZ9cgcHwAIoZxQkRUAFk2DJ1RwepkpfqJMsGrCH88+fAWNBITaZYWthFbwUU9T8luw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=gSNyLBdW;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC94606A31F;
	Sat,  2 Jan 2027 11:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACC94606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=gSNyLBdW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798887792;
	bh=um55bGTP7TanYCRoboDwOBrpYq/jVO8Q5spxz0+lwB4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=gSNyLBdW4r2hygevkjtEOV7tZxVTZC9qcUjHaHynsji/+0SvU2QbdEq0mTldsMNz9
	 /d8pL7Bwcz/iMNd24kKKsWSZCdeCRRyvoWiG/GP76//+zrw2tTraKFu5llm1YbY5WG
	 se7mapUdxHxDKJVF1YhYQ3mkKazdLaF71tXm5JKE=
Date: Sat, 2 Jan 2027 12:03:12 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Sasha Levin <sashal@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Alexei Starovoitov <ast@kernel.org>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, linux-kbuild@vger.kernel.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/3] kbuild: Regenerate module BTF when the link
 command changes
Message-ID: <6e91f534-f36f-47e2-86f0-59faa14a1562@message-id.t-8ch.de>
References: <20270101224022.804008-1-sashal@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20270101224022.804008-1-sashal@kernel.org>

On 2027-01-01 17:40:20-0500, Sasha Levin wrote:
(...)

> Fixes: 5f9ae91f7c0d ("kbuild: Build kernel module BTFs if BTF is enabled and pahole supports it")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Thomas Weißschuh <linux@weissschuh.net>

(...)

> +# A module that is linked again has lost its BTF
> +define rule_ld_ko_o
> +	$(call cmd_and_savecmd,ld_ko_o)
> +	$(call cmd,btf_ko)
> +endef
> +
>  # Re-generate module BTFs if either module's .ko or vmlinux changed
>  %.ko: %.o %.mod.o .module-common.o $(objtree)/scripts/module.lds $(and $(CONFIG_DEBUG_INFO_BTF_MODULES),$(KBUILD_BUILTIN),$(objtree)/vmlinux) $(and $(CONFIG_KALLSYMS_LINEINFO_MODULES),$(objtree)/scripts/gen_lineinfo $(srctree)/scripts/gen-mod-lineinfo.sh) FORCE
> -	+$(call if_changed,ld_ko_o)
> -ifdef CONFIG_DEBUG_INFO_BTF_MODULES
> -	+$(if $(newer-prereqs),$(call cmd,btf_ko))
> -endif
> +	+$(call if_changed_rule,ld_ko_o)
>  	+$(call cmd,check_tracepoint)

Nit: Why is check_tracepoints not part of rule_ld_ko_o?

>  
>  ifdef modfinal-first
> 
> base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
