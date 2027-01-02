Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888125;
	b=isFEYvA3tULSe0wKUyd6uXUS5hJco3XtQrCxSKOCUnJHrWQhOpGzECkjgCC5XRPzJMAQ
	 eyAeL0Zzu/Z8O76BcsTg+wNwwaFxLgxNd1r+kGjxKk/AYi0uVPh46lK/QI0cxnt6rcB0W
	 4MxB2i4DwlTAV1Ylw8PtOjb5n2avl2sOivtuLwZaS7saVMmC4Y0YhHzScUaxb8SvMxCya
	 BhmCqq9+JwMVmDrvX8hyoYMDUv6J3nBRcJ2IMGJ2c1mN/D+Cggd66bliBlZINyMeCEJW+
	 g3pwCYDKqbHETFvJXgWN1wiswiLq8xHscGkGWdo9PxVGQGtHPWAGkz5ld0ytYJvGrrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888125;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=G6WeoNnWi/UNxEOQo28eZNjb1R7McvpZR7g3BatBiIw=;
	b=DXxSXVg1nFkJPVXFrT5ARX/hcKZkwilKeDAICiC+mwtYAIjHCWY/uMbzEfPnOLd0lB3H
	 PzGcEIRj3JGDXVN+D8ZvM5EbD3ztv90hf8v+4+GMRxyF3cPA/FriA3iS8KidEa8uoh+z1
	 o773ua9kI6KtyGqN2mbEhbaAelGoGpRh5N3TGMilmrMoJO32TBR4DElC6xcFYtbthf9Ik
	 rqa5vnjpEWkK83rf0BV7/ZJumGLQCSQ798rLOlqWcLk/LlJzvMkneZyVB0llekPSUWjTG
	 exWMK59sa+Vrs/guj/Yt1r17sAcg+kbYRpFK/wecOMRmIEUlg571X1rqu5hRmnuS/7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=Q7H6a9uD;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D76606A31F;
	Sat,  2 Jan 2027 11:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D76606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=Q7H6a9uD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798888123;
	bh=E+I0/Q2WTaQBkIOpdxXI+WiCPMJwU89BEclub3XyaKE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Q7H6a9uDh3O0aYWMx5LTfscu3eT9drNsQ/9GDAj17M432C4UWuhjeC3Xhi1nCffZZ
	 Et6gwBRlOpvhdP07dqq8S2yrgNscU9RFeGyRr8m5LAFQ6DNTlK8HGcSpOS/I06aQ2E
	 7v/c7tRzdQ2tfedzclPssklBXLODFnk9sjOSctVE=
Date: Sat, 2 Jan 2027 12:08:43 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Sasha Levin <sashal@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Alexei Starovoitov <ast@kernel.org>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, linux-kbuild@vger.kernel.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] kbuild: Relink modules when scripts/gen-btf.sh
 changes
Message-ID: <117d6097-f25d-4945-8dd7-6496a0afc6c0@message-id.t-8ch.de>
References: <20270101224022.804008-1-sashal@kernel.org>
 <20270101224022.804008-3-sashal@kernel.org>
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
In-Reply-To: <20270101224022.804008-3-sashal@kernel.org>

On 2027-01-01 17:40:22-0500, Sasha Levin wrote:
> scripts/gen-btf.sh generates the BTF of a module, but it is not a
> prerequisite of the module. A full build does not show this: vmlinux
> depends on the script, and the modules depend on vmlinux. A module that
> is built as a single target keeps the BTF that an older version of the
> script generated:
> 
>   $ touch scripts/gen-btf.sh
>   $ make V=2 lib/tests/lineinfo_kunit_test.ko
> 
> The module is not linked again.
> 
> Add the script to the prerequisites of a module if module BTF is enabled.
> 
> Reported-by: Petr Pavlu <petr.pavlu@suse.com>
> Closes: https://lore.kernel.org/all/0eaf9ad0-4add-4bd5-a652-acc454029f6a@suse.com/
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Thomas Weißschuh <linux@weissschuh.net>

(...)
