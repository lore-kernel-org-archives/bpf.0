Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381759;
	b=f0E4Z6hCqeW0vIayvmK+9BOzV1A8bEOudrm8ZDg8LKyJ+Jv1IBvVdd7pKaO/rEWcqbKg
	 YaCFtz72LHMwytS5P43OvCLcFW/OpSMxR4h4cJqsRE+nUwpMxV8183nYDNJlOZaZXVjry
	 ZY7zJ7UCbTPy/hVqALGRhCOq8n4S2jrslnZZqUPQbGwFlMAUiBxNhXswR13WMaYCDeqUg
	 XHGo5+DC7W9pERqT8DSLF8w1fgY5toglIfMzem+5eYbQccpM3PjBrgUWofy2TPJ/5Rjes
	 oViarJIa5+aFEf9D6kVOTUBvvOj4yN+Z/l7VIgyLMaEiKGyUlaqQEmGtkpa/hPsUzfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381759;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OftY7sLZ/SUkPNXyI/0m0gVOx0NUtAXX8hvd0IOVdWo=;
	b=fl+6NwrcSg0v3JN0vm+Mnd2nZDnptLMA9SyyUr3OzwD3TYUKyIjhSJlGtdnm7XNuyf61
	 Epre2y2nkyQWM2eSjerGTODSBkvT+LGV9T+xPLjoSI4CsRAUbq67wG4ouGWGMfrqn+J/s
	 AhTMz2dy2C2KJ2qdhHRMCwJw+mcgu7b6ELqOCAzS2aFNtjdBaI/9XUcfUSVFrhDZAfbLZ
	 jv09b0TDNUou7mjhzL5ryktLrA1wNPjHF+cvpLW1OFYfxeD5kqCOQsfuZ3d8cT1oztnxt
	 U/qf7gUh+lOtga9ZNBO0Oa1OLjU5QI22SZWcw7Pxxhv8jyloED8ZGQlA22YhQ6Catfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFqggPeE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9417606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 00:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFqggPeE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 568F01F01565;
	Wed, 16 Dec 2026 00:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381759;
	bh=OftY7sLZ/SUkPNXyI/0m0gVOx0NUtAXX8hvd0IOVdWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QFqggPeENOK2FkpXW9ySnoE5YU258+UsQtFa5a8g+ORRbzZrW2A/AM/3oeiWEO2VY
	 rNniqaiHG7q8dY/GKIMLSgtXGFToCEXzduHpCYIEocNAjutfZ/YW1232ghytaVBJql
	 JnsudKgyQDOWKDjtLXzIkGRnUzOMjbYn9gkkL2jxGtCsOpJWukJFefw+gT+7WEIJwm
	 gKhlvGgu38XX3bKslpnF8UQW2R8ypsjIwCN3WbvIZW1UAS1VzkC55hT5OaDlaEG0X6
	 oKV8ICP0M0/mnNPQd57U69sxox4gz97bgTNyHifzNVcMDteWIzf68AkDtKCn8DVH1c
	 NS2kx8TEqirIg==
Message-ID: <sashiko-outbox-271725@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 2/3] libbpf: Reject split base BTF in
 btf__relocate()
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Earle" <John.Earle@Blackchamber.io>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261215-btf-relocate-split-base-v1-2-5d742a416c02@Blackchamber.io>
References: <20261215-btf-relocate-split-base-v1-0-5d742a416c02@Blackchamber.io>
 <20261215-btf-relocate-split-base-v1-2-5d742a416c02@Blackchamber.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 00:42:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] libbpf: multi-line comment style violation in btf_relocate()
--

commit 11107ecb02cf2997f85a4951afcf5f02943f9e5c
Author: John Earle <John.Earle@Blackchamber.io>

libbpf: Reject split base BTF in btf__relocate()

This commit rejects split base BTF in btf_relocate() by returning -EINVAL
with a warning when base_btf itself has a base BTF.

> diff --git a/tools/lib/bpf/btf_relocate.c b/tools/lib/bpf/btf_relocate.c
> index 250760b138b5c..b83fb467a10d8 100644
> --- a/tools/lib/bpf/btf_relocate.c
> +++ b/tools/lib/bpf/btf_relocate.c
> @@ -454,6 +454,15 @@ int btf_relocate(struct btf *btf, const struct btf *=
base_btf, __u32 **id_map,
>  	r.dist_base_btf =3D btf__base_btf(btf);
>  	if (!base_btf || !r.dist_base_btf || r.dist_base_btf =3D=3D base_btf)
>  		return -EINVAL;
> +	/* Base name offsets index base_name_cnt[], which is sized by base BTF's
> +	 * own string section, and split BTF string offsets are shifted by that
> +	 * same length. Both assume base BTF's strings start at offset 0, which
> +	 * does not hold for split base BTF.
> +	 */

[Severity: Low]
BPF code (including tools/lib/bpf/) uses the modern multi-line comment
style where the opening /* goes on its own line and the comment text starts
on the next line, even when surrounding comments in the file use the older
style.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-btf-reloca=
te-split-base-v1-0-5d742a416c02@Blackchamber.io?part=3D2
