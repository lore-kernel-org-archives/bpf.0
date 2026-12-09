Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852888;
	b=SgpmKriM2WTVl2sMdHZYYqeN/7qCvzPZIWFHMrvybsTgJJS4xHFB/kgQVtx559u3FikP
	 Xu8holOk6PmP6uzSKXhRvU5AsQlpFabjA1zRgBgjd3OzpweUMgUTmsK5h5/zRyo0ocePi
	 C/Kdhls4ru4ygJ6UF6/fiFtQlzoHrjZUzlfZuj7mTO6qEjdB4r4f+AERGw6NPuOPuf1jj
	 TL7IeF42YsmrS6IM3MZIIHmaHCI54iICSwhnxLXsJDyW270r7VeSyhdMO3v2zIpSwodZw
	 kGmKZglaNwMr12d0ob2U+YWgHzGAa9r/czArGIfg4u6H4RtehvpF/CyiFMOpL5qsbww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852888;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=r9LWMtiE+gLn4eN4553wPJS/PD+n9v+TZKi7iVJnpNI=;
	b=Oo2+Ie0Yf8Gpxj1c4qmvXS8wT17LFKQkw0Xfg2aR/O3LuqLe+UTRR50KKUI0b25lGygS
	 XqKpT490a/6TnofN2Um65ceQtxEFy35XTHigRTlh3Ga+HPe0unTqA+iNXjw15yl4RsYBz
	 U9mZTfk8cfQSpMIyl2IrYu37VLOAaOEn9wNuE4fRV3oscUjdCL9KZDgGG1mYJybwQt1UR
	 j9K6d96MmkwAZ5NOPNJR/TElCWKGl9MaUBop00BXkoB1VCCiC2ij8eThuWWvyQpaEQRQL
	 Ft9adcP0Ltz+NKOIYLoPdxYcFdaKDrDJ9M81OutJeS/nHXPAdI7BdPXMxWG1UUpAHpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S2/9GW8Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2271F606A31A;
	Wed,  9 Dec 2026 21:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2/9GW8Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A76A21F0092B;
	Wed,  9 Dec 2026 21:48:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796852887;
	bh=r9LWMtiE+gLn4eN4553wPJS/PD+n9v+TZKi7iVJnpNI=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=S2/9GW8ZKdKci8yD7AWXQbVSWLAfqXntc79pJvRXDIsT0B0o4heTuQaRkCMD+QBa/
	 W+e5RszvBKwi1iOIuJY5HjjuwsIP06c3hqG+tgyv81JoKPjJyO0S4CzHxjWLvaF06e
	 ipRXI3I1A8OYZPjvKfSKH8/O1ZvCRS39eMKSbqvcE6UPL4ZAut6Gt304mU1GnZasXh
	 mkmhEVUS+Qi8jA7C9AezUx5OpBOtEZ3M2uBqndFGJYEK4kLx6ymFtAMrn90B6eDM5B
	 JZ4kTn1iAKP4jQbsIAkrlKYST3DwNsBNHyVoFqt7lJvYvXqhbf/9tLEI9B3tGR25hK
	 yjCH5bgaIBSlA==
Content-Type: multipart/mixed; boundary="===============3499989889825200876=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <de8f13edaf09788754e3634667cb000419f3d6a9bccd3b25fac9873231c59ec9@mail.kernel.org>
In-Reply-To: <20261209210653.7460-3-emil@etsalapatis.com>
References: <20261209210653.7460-3-emil@etsalapatis.com>
Subject: Re: [PATCH bpf-next 2/2] bpf: Speed up kallsyms dumps
From: bot+bpf-ci@kernel.org
To: emil@etsalapatis.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,daniel@iogearbox.net,peterz@infradead.org,linux-kernel@vger.kernel.org,emil@etsalapatis.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  9 Dec 2026 21:48:07 +0000 (UTC)

--===============3499989889825200876==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Speed up kallsyms dumps

TL;DR: Nit only: after this change nothing reads the bpf_kallsyms list except
list_empty() checks on lnode; asks whether the list could be removed in a
follow-up.

> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c

[ ... ]

> @@ -1107,28 +1124,44 @@ const struct exception_table_entry *search_bpf_extables(unsigned long addr)
>  	return e;
>  }
>  
> -int bpf_get_kallsym(unsigned int symnum, unsigned long *value, char *type,
> -		    char *sym)
> +int bpf_get_kallsym(struct bpf_kallsym_cursor *cursor, loff_t pos,
> +		    bool first, unsigned long *value, char *type, char *sym)
>  {
> +	struct latch_tree_node *node;
> +	unsigned long addr = 0;
>  	struct bpf_ksym *ksym;
> -	unsigned int it = 0;
>  	int ret = -ERANGE;
>  
>  	if (!bpf_jit_kallsyms_enabled())
>  		return ret;
>  
> -	rcu_read_lock();
> -	list_for_each_entry_rcu(ksym, &bpf_kallsyms, lnode) {
> -		if (it++ != symnum)
> -			continue;
> +	/* Start at zero for the first position, otherwise resume the walk. */

[ ... ]

> +	node = latch_tree_find_ge((void *)addr, &bpf_tree, &bpf_tree_start_ops);

this isn't a bug, but with bpf_get_kallsym() now walking bpf_tree, nothing
reads the bpf_kallsyms list any more, and only the list_empty() checks on
lnode are left (in bpf_ksym_add(), __bpf_ksym_del() and the
!list_empty(&aux->ksym.lnode) test).

Is the list still needed, or could a follow-up remove it and track
membership another way?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48409209541
--===============3499989889825200876==--
