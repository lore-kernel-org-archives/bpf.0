Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548683;
	b=aNntZTex6G6+uw7xOKZtb2OpptquyWiiizu6g+KsYd6GKc1j4LW2KLQhoMvcwOiYNwro
	 V9oUKqbhQfLDz13N7/avrtUZUssLSZDLD/gXjhTOm4hX8Gbc+eWHoJI5LRtgtlipfOFZH
	 oMDe8ugY7hRsHgxuL9j5udJGJvuQmqutvhJKm4/3MyF66/ysn8xoK5gJzFrBjttjCLY/a
	 WnKLABm+gxFBZOVbp6whzpPykdI8YfMtBDqNQn024vd4SHcHJ90HchhZo3Bxk25n4QjLT
	 7wfp7r7itp6y0WsQn3ApgW4SCl0cnHM7/vYajLwTbqyHGSntqOXPuqlpBN+Oavo5ugA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548683;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4l4IMj+kPP4gAMNVU17OkmQgyjJRPKIMfTrJjRHgxzM=;
	b=qrXnAzk9LZlcsyretX3r5zDyYg+vPEpCN+Ax39RbzjyPKR3xVvGAr0QSv7u3piVV32kd
	 zyS5ydPvo8ODCUDA3bTmSQeTohKgNJR/WEJ1RTNpJyCB/F5UmdZCILgYrnLxaJKS+ILdK
	 TDkIq+Awtdb7BeKnbzoBhRMmsCkZMnmDr4zc+eWAHg09AOOl32V7VNOcKbbwbZVNeYN8B
	 TilVM5MA8ZMw3M4p6FGGd6DdKGGs1fryMuLaDKfWo7bChP+1rdN+lSd5R65LB30zyQsmf
	 jQmXyAqyZeGzZWzrEVaU+VU0isdpUclPb97QzEtiotv0YmLPiwBfRktMnuwPV9j+PUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ctu0O2uG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230D2606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ctu0O2uG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4235F1F000D9;
	Thu, 17 Dec 2026 23:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797548682;
	bh=4l4IMj+kPP4gAMNVU17OkmQgyjJRPKIMfTrJjRHgxzM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ctu0O2uGAmsy22a4ei8sdF1lP97lz9a514hkuN1yA+VvnFqR4zgxZfLxnkAGvyDzi
	 oKRq0+kF0JQZzKfKbKY818fJDhZ9jFclufbS+zGAei3cIxd0xw+PwynB2aG9tSbtRh
	 AhKfSs8x8gwv2RIzZe4Av1rYlcugeTGD9P1DGDYn6C3eJkY9zml36KcsAeKa8T1Wt+
	 Nm33Ub1UjbtMP/QcwDGnQc55u3kH1tuJu5hr+vQ8Uepx5pMnNnZSpwQkgt6cGrlaEQ
	 futqOinHaz3I7nX632I99/bIA0zoQ6GgaFTZIKmoXA4bIKieVy9/lymiZT+UuPe6fk
	 wGc7XYof592Rw==
Message-ID: <sashiko-outbox-276357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 1/4] bpftool: Show the cgroups a struct_ops
 is attached to
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261217225220.14115-2-jiayuan.chen@linux.dev>
References: <20261217225220.14115-1-jiayuan.chen@linux.dev>
 <20261217225220.14115-2-jiayuan.chen@linux.dev>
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
Date: Thu, 17 Dec 2026 23:04:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] bpftool: build_cgroup_attach_table() silently ignores link
  syscall errors
- [Low] bpftool: quadratic realloc and O(M*L) scan in struct_ops cgroup
  display
- [Low] bpftool: do_show() scans all BPF links before validating or
  matching maps
--

commit 33468131a392c74938c73724c2b1d073cb47ec45
Author: Jiayuan Chen <jiayuan.chen@linux.dev>

bpftool: Show the cgroups a struct_ops is attached to

This commit extends "bpftool struct_ops show" to collect cgroup IDs from
struct_ops BPF links and display them under each struct_ops map in plain
and JSON output.

> diff --git a/tools/bpf/bpftool/struct_ops.c b/tools/bpf/bpftool/struct_op=
s.c
> index 835e5e561f7fc..05b6d1f85d343 100644
> --- a/tools/bpf/bpftool/struct_ops.c
> +++ b/tools/bpf/bpftool/struct_ops.c

[ ... ]

> +static int build_cgroup_attach_table(void)
> +{
> +	struct cgroup_attach *tmp;
> +	struct bpf_link_info info;
> +	__u32 len, id =3D 0;
> +	int fd, err;
> +
> +	while (!bpf_link_get_next_id(id, &id)) {
> +		fd =3D bpf_link_get_fd_by_id(id);
> +		if (fd < 0)
> +			continue;
> +
> +		memset(&info, 0, sizeof(info));
> +		len =3D sizeof(info);
> +		err =3D bpf_link_get_info_by_fd(fd, &info, &len);
> +		close(fd);
> +		if (err || info.type !=3D BPF_LINK_TYPE_STRUCT_OPS ||
> +		    !info.struct_ops.cgroup_id)
> +			continue;

[Severity: Low]
Should build_cgroup_attach_table() report non-ENOENT errors from the link
syscalls instead of ignoring them?

Right now any failure from bpf_link_get_next_id(), bpf_link_get_fd_by_id(),
or bpf_link_get_info_by_fd() (such as EMFILE or EPERM) is silently skipped,
so bpftool exits 0 with missing cgroup IDs.

In tools/bpf/bpftool/btf.c, build_btf_type_table() checks for ENOENT and
reports other errors with p_err().

> +
> +		tmp =3D realloc(cgroup_attachs,
> +			      (nr_cgroup_attachs + 1) * sizeof(*tmp));
> +		if (!tmp) {
> +			p_err("mem alloc failed");
> +			free_cgroup_attach_table();
> +			return -1;
> +		}
> +
> +		cgroup_attachs =3D tmp;
> +		cgroup_attachs[nr_cgroup_attachs].cgroup_id =3D info.struct_ops.cgroup=
_id;
> +		cgroup_attachs[nr_cgroup_attachs].map_id =3D info.struct_ops.map_id;
> +		nr_cgroup_attachs++;
> +	}
> +
> +	return 0;
> +}
> +
> +static void show_cgroups(__u32 map_id, struct json_writer *wtr)
> +{
> +	bool first =3D true;
> +	unsigned int i;
> +
> +	for (i =3D 0; i < nr_cgroup_attachs; i++) {
> +		if (cgroup_attachs[i].map_id !=3D map_id)
> +			continue;

[Severity: Low]
Can growing cgroup_attachs one element at a time and linearly scanning it
per map become slow when many cgroup struct_ops maps and links exist?

Each matching link calls realloc() for a single additional entry, and
do_search() invokes show_cgroups() for every struct_ops map, giving O(L^2)
realloc copies and an O(M * L) scan.

Growing capacity geometrically (as in ptr_array_push() in
tools/bpf/bpftool/btf.c) and indexing by map_id with a hashmap or sorted
array would avoid both.

[ ... ]

> @@ -347,9 +434,14 @@ static int do_show(int argc, char **argv)
>  		search_term =3D GET_ARG();
>  	}
> =20
> +	if (build_cgroup_attach_table())
> +		return -1;
> +
>  	res =3D do_work_on_struct_ops(search_type, search_term, __do_show,
>  				    NULL, json_wtr);
> =20
> +	free_cgroup_attach_table();
> +
>  	return cmd_retval(&res, !!search_term);
>  }

[Severity: Low]
Is it necessary to walk all BPF links in do_show() before validating the
arguments or finding any matching struct_ops map?

build_cgroup_attach_table() issues four syscalls for every active BPF link
in the kernel and acquires the global cgroup_bpf_mutex in
bpf_cgroup_link_fill_link_info() for each cgroup link, even when
search_type is invalid or no matching struct_ops maps exist.

Deferring table construction to the first __do_show() call (and filtering
by map_id for single-id queries) would avoid this work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217225220.1411=
5-1-jiayuan.chen@linux.dev?part=3D1
