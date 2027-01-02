Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888067;
	b=gL4QB49F/TFV6hcntp5SW0dWjADWQVvfMXyD7re5ocH8IywKr8kaPS0xpyb7t1nyYAvY
	 v/sV1clOOCe4iavVjySfDzYEaAbbwgq5UGrEtfh7BNhG0xSMHkswSAURU7PO1OdsdE6Fp
	 MJGSs+cCeXD7i3Vu8/5dPPiU8WEGyBVU9EqvaElQ1e+drlx4HMITV/Bpcxl1V/GO5RkEh
	 URAAvzKEpLZnMed6y3c6FcPQ7bXT/o4z+8+RVYjKJo8KIZGWRyL43KE/Sr3z+7nCFvke7
	 qKCva0btLMq/h+Wh5ivsJIsEW/MwHI9dN/649hKdJbPkfI5y0f3CT5KyBPX/QbNTi1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888067;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=4dtHyKhRXWFXAK3v9LSvKmHAEDjq7/K2hLKrO1dCiw8=;
	b=VT1bIaKXCoaJJ73Yl4HH5G5BmBUkfRjEAfzswPk4U2wQ+xgC0ehbi9kscscmDFbXC3K3
	 0bPJvclUQLI8UuPRMopma6qh6td24MRAcdPHMyXb3x84Wj28RMq584VFHrs/5qj6vVaIa
	 N6DGi6RFcI9ZyMqZEkpzTbpjF1a7paDtv0tmnqO4wM8DTBWhbGeqrhSxproicl2gr7/GE
	 R7ausK7PPqJyf5mi88i5dH7t7cLn94Yo70E0qUkh81viIMo333bM7WeWvFvE6shGx9x8u
	 NnVNCCKnnovMLpvaloTeqaJu2UiRHjgvi6bb0G2Swt8cOq9ZxYQBYeTjtvYXrHcJPgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=WBUni9uh;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AB7606A31F;
	Sat,  2 Jan 2027 11:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9AB7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=WBUni9uh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798888064;
	bh=Sb86KqMEaMPI0FlBhM8DZLJTBa/DQHM2AFWhV8wsIjw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WBUni9uh6mFvAUoSAzq4gg+XjzGsRs6Ab7wzoN0vy5Yn1cgjUEolHoGGR11JStZr1
	 0/eTy0/nD2ijVikpQFeUO+HyDoKZqi5yspEa13CjTyoBiEp++JYuBbJUq9qhSSitqR
	 EbX1EdQH0cy2X6/93nvq62zOVqzSB30LNK2pCaoM=
Date: Sat, 2 Jan 2027 12:07:44 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Sasha Levin <sashal@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Alexei Starovoitov <ast@kernel.org>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, linux-kbuild@vger.kernel.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/3] kbuild: Collect the optional prerequisites of a
 module in a variable
Message-ID: <c21ab4b8-571d-4787-92e9-15e8a7e0c00c@message-id.t-8ch.de>
References: <20270101224022.804008-1-sashal@kernel.org>
 <20270101224022.804008-2-sashal@kernel.org>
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
In-Reply-To: <20270101224022.804008-2-sashal@kernel.org>

On 2027-01-01 17:40:21-0500, Sasha Levin wrote:
> The rule that links a module names all of its prerequisites on one line,
> and wraps those that depend on the configuration in $(and ...). Collect
> these in ko-deps instead, each next to the command that needs it.
> 
> No functional change.
> 
> Suggested-by: Thomas Weißschuh <linux@weissschuh.net>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Thomas Weißschuh <linux@weissschuh.net>

> ---
> New in v3.
> 
>  scripts/Makefile.modfinal | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/scripts/Makefile.modfinal b/scripts/Makefile.modfinal
> index 1cea573700b31..c57e7e1a8c751 100644
> --- a/scripts/Makefile.modfinal
> +++ b/scripts/Makefile.modfinal
> @@ -66,6 +66,8 @@ quiet_cmd_ld_ko_o = LD [M]  $@
>  		$(KBUILD_LDFLAGS_MODULE) $(LDFLAGS_MODULE)		\
>  		-T $(objtree)/scripts/module.lds -o $@ $(filter %.o, $^)
>  
> +ko-deps :=

Nit: I slightly prefer the ko-deps-y pattern a bit more:

ko-deps-$(CONFIG_DEBUG_INFO_BTF_MODULES) += $(srctree)/scripts/gen-btf.sh
ko-deps-$(and $(CONFIG_DEBUG_INFO_BTF_MODULES), $(KBUILD_BUILTIN)) += $(objtree)/vmlinux
ko-deps-$(CONFIG_KALLSYMS_LINEINFO_MODULES) += $(objtree)/scripts/gen_lineinfo $(srctree)/scripts/gen-mod-lineinfo.sh

(...)
