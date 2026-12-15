Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330677;
	b=qYkApELjAp1DTg3wmkovmkLwbNsimJvge49MtIlIUuk5V1OxN52wZ23bxvb44PXozuqE
	 1+GHFPpbAN1lQTmU7jhBMrJVqxNjrvbgSO4BCSCQXh3TET6xie/N0uF/D0YJ5OxiqBM0U
	 gBLt3tbT/s+dRQMc6l51X37PQQNp+cdA/SH9bDxWAA+e42F831wUZzQCGhG+A+4Q1uGxX
	 /Dao45+XEPUf6gNnAzVEBiQS7yD+lSK+nKdF6iJ3qROX0f5BIYnNLqqKCvXp+5x/23Br6
	 0gw3K7tupDYrGl+6tPqPmv3oQyl7P8hvJwO2tJhveRWpBtEiA52ucYrcAJi9puNo4sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330677;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4f8fs3PaD5QMMoTMfpwbzb37zQfEutTDm3xU+p4ehgs=;
	b=J+N6xaHpOR9tpLOoD11bOZfGKQyjLgd6Hqcv4dQB+LhAGoG6+LWI9qiNfAh1Ym0xLiZA
	 r428o/HneBZej1zOa+ieqm1D8gQicUa/V0NxaPPMxZEEthFmcXXZolI62fLKPVFZqIB4e
	 imfpWgCL9NDytzcYVOfnpicd49q743hz2HqVc4ICGS6+u3onTLXjKBTJbV2aASeHgTV2e
	 KCN9BI8S2nHtWoWbClf6NaMmO/75UDOKsa8vctOHspgr+RkWvo+rgL0CtWxuerPPhpx/o
	 PlfL+jZCam0BeL5npbcr7E51Hsa2nZ+E1wDl9XIsjgywOnxnSPVzpVYOsBi+CR1pU7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Bcs/NTAG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9204D606A329
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 10:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bcs/NTAG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 180431F0156B;
	Tue, 15 Dec 2026 10:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330677;
	bh=4f8fs3PaD5QMMoTMfpwbzb37zQfEutTDm3xU+p4ehgs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Bcs/NTAGvpN1utns6Uql+yu/IY5R//3LgeNP85kyS9nDIAyDbPACUPTv7wJku/q+F
	 qUrx11rW5DJGIDMfbRHN9NZOChBHmlUebxx2BNwoSc6q0SKvcjRPeimJ4U96TYXDyS
	 OVyRM1wy9HgrtHbjPug9HBMejOv5Z9YXnQCdTGLseS4Z07K/6umamM4/Wur2EuQA9W
	 neqJy991erIThPf5oddqmjtqVkF9YcB72brDqrdLftOgBMVZNP2mfhHHZw0F+QvSqq
	 2LiYB/Vy4GeLEVgssl2yiFxu06k1kSzSJyGcNd2YIF13+URgHkQnzf8UjqiBiD/u1d
	 Wq6xm7l1+wh6Q==
Message-ID: <sashiko-outbox-270384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 1/4] bpftool: Show the cgroups a struct_ops is
 attached to
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261215101923.12874-2-jiayuan.chen@linux.dev>
References: <20261215101923.12874-1-jiayuan.chen@linux.dev>
 <20261215101923.12874-2-jiayuan.chen@linux.dev>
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
Date: Tue, 15 Dec 2026 10:31:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] bpftool: unpropagated realloc() failure in
  build_cgroup_attach_table()
- [Low] bpftool: use modern multi-line comment style in struct_ops.c
--

commit 9ed66d3733491441dbaa36845082116236c2ad6c
Author: Jiayuan Chen <jiayuan.chen@linux.dev>

bpftool: Show the cgroups a struct_ops is attached to

This commit updates "bpftool struct_ops show" to collect cgroup IDs from
BPF_LINK_TYPE_STRUCT_OPS links and display them under each struct_ops map
in both plain-text and JSON output.

> diff --git a/tools/bpf/bpftool/struct_ops.c b/tools/bpf/bpftool/struct_op=
s.c
> index 835e5e561f7fc..a6f45f90c4485 100644
> --- a/tools/bpf/bpftool/struct_ops.c
> +++ b/tools/bpf/bpftool/struct_ops.c

[ ... ]

> @@ -316,6 +326,70 @@ static struct res do_work_on_struct_ops(const char *=
search_type,
>  	return do_search(search_term, func, data, wtr);
>  }
> =20
> +/* A struct_ops map does not know the cgroups it is attached to, its lin=
ks
> + * do. Collect them from all struct_ops links.
> + */

[Severity: Low]
BPF code uses the modern kernel multi-line comment style with the opening
/* on its own line.

> +static void build_cgroup_attach_table(void)
> +{

[ ... ]

> +		tmp =3D realloc(cgroup_attachs,
> +			      (nr_cgroup_attachs + 1) * sizeof(*tmp));
> +		if (!tmp) {
> +			p_err("mem alloc failed");
> +			break;
> +		}

[Severity: Low]
Should build_cgroup_attach_table() propagate this allocation failure back
to do_show()?

Because build_cgroup_attach_table() returns void, do_show() continues into
do_work_on_struct_ops() after p_err().  In JSON mode (-j/-p), p_err() has
already written an error object, so the subsequent output emits a second
comma-separated value and produces invalid JSON.

In both plain-text and JSON modes, this also displays truncated cgroup_id
lists and exits 0 if do_work_on_struct_ops() succeeds.  Returning an error
from build_cgroup_attach_table() (after freeing cgroup_attachs) so
do_show() can return -1 immediately would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215101923.1287=
4-1-jiayuan.chen@linux.dev?part=3D1
