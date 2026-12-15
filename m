Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330790;
	b=DJCDGFrRwt0kRbbWCynNaK3YnjdBpzVZyqDczzxm2t8IpX2w2K8lqYt/uPMi3uxevTAt
	 ZqMXyPFQeVluIRRocjTRs/baZZxTI+9rUYv+e/6/aAZyIHNHDj7nWwwTw2/VN2QoBS1q0
	 m78lZ7DU+4YCIR7F5zSOTYFhY64jwleFiBZQF1XE5DenofMxFt/NvAQnbWvqRpyPLAWo9
	 uPYm+AAPWsoO32VRZLNXj+7o3HOFiuPCprX9LPaBY6qG2PnJs8DnzsXas9a/Jqt6QXy63
	 L+WMHU/2KjyoMEnkIIf6C5irxpCHGX69rZqV9sAusiRU7hgATxsl1yies/gvhLzajEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330790;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v7HMH3Tzb7N96jOUNMwZvYqiBj8EzYUtAYLPrIotlF8=;
	b=a0aHpY7Rxj+DKC/uPV6Lk2o7aWOq+esMTfoYhvb8eUcLlOapzIqYxCM6Dz0KvAT+47NE
	 ovvxvP5doochsy85IYsLObPq23Y7EbG47Pnj7+zxXSJ2ZlwNNgb3qlF306EQ6AxJUxzIs
	 MbqkOBiax5lLTeazpZOxxPaF85OqiT6SN0tmXfsHJa17W3qCVXky3KhYmjYnlMT33C7dm
	 TumZSn70pTIh1IfG0nj3n/nENzj1BAdF/1hQILarPbrnw9xWUyjGeisfwSn3vLwrGgTf9
	 fw2Zcaz8fzIxprW6e7oZA5OEoWXGmHl6yS4KJ+YcucQAvkFRsunyubT3gDfT0Ni6lSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5U8lVgr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13426606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 10:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5U8lVgr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B6D31F00936;
	Tue, 15 Dec 2026 10:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330789;
	bh=v7HMH3Tzb7N96jOUNMwZvYqiBj8EzYUtAYLPrIotlF8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=M5U8lVgrjLSU7U3mAmx8HlS2ihPy3vqVOfL2eXuA4DHcqoPDKeoAOg0lswTTZDQFh
	 kEhkqGOG88xXgL094JXyGD+cB3skSJBKwI52cqgHytlLIfL3KjyXYDkcIA9K6yeLpU
	 JeamEoiy4MaYMn89JlDPNSibcqTxDr5yAH2o2/CSYUcxy2xrX1443keLxa7pzYnmFW
	 VQVtMVGg2i1avK0lPU5U+BtfIgGZITUnfwgPXxo/bvvWEsem8uGc9RDabjasJrRDQx
	 hMjtFE0e4cgBeRNNocR9eWfRstJpjRqpHuItgAAJK30MHiqFzqUhfmR2HBEIy4Ktap
	 offTC6vEd8lBA==
Message-ID: <sashiko-outbox-270386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 4/4] bpftool: Show struct_ops attached to a
 cgroup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261215101923.12874-5-jiayuan.chen@linux.dev>
References: <20261215101923.12874-1-jiayuan.chen@linux.dev>
 <20261215101923.12874-5-jiayuan.chen@linux.dev>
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
Date: Tue, 15 Dec 2026 10:33:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] bpftool: missing validation and OOB read in
  struct_ops_type_name()
- [Low] bpftool: show_struct_ops() silently drops output on ENOSPC or
  query error
--

commit d58f0a44c7c30ac2a9753aa671bb6cf93f81c604
Author: Jiayuan Chen <jiayuan.chen@linux.dev>

bpftool: Show struct_ops attached to a cgroup

This patch extends bpftool cgroup show and tree to query and display
BPF_STRUCT_OPS maps attached to cgroups alongside regular cgroup BPF
programs, in both plain and JSON output.

> diff --git a/tools/bpf/bpftool/cgroup.c b/tools/bpf/bpftool/cgroup.c
> index fee1a260f6d1a..1f571fa597111 100644
> --- a/tools/bpf/bpftool/cgroup.c
> +++ b/tools/bpf/bpftool/cgroup.c

[ ... ]

> @@ -284,6 +286,87 @@ static int count_attached_bpf_progs(int cgroup_fd, e=
num bpf_attach_type type)
>  	return prog_cnt;
>  }
> =20
> +static const char *struct_ops_type_name(const struct bpf_map_info *info)
> +{
> +	__u32 id =3D info->btf_vmlinux_value_type_id;
> +	const struct btf_type *t;
> +
> +	if (!btf_vmlinux || id >=3D btf__type_cnt(btf_vmlinux))
> +		return "<unknown>";
> +
> +	t =3D btf__type_by_id(btf_vmlinux, id);
> +	return btf__name_by_offset(btf_vmlinux, t->name_off) +
> +	       strlen(STRUCT_OPS_VALUE_PREFIX);
> +}
> +
> +static int show_struct_ops_map(__u32 id, __u32 attach_flags, int level)
> +{
> +	const char *attach_type_str =3D libbpf_bpf_attach_type_str(BPF_STRUCT_O=
PS);
> +	struct bpf_map_info info =3D {};
> +	__u32 info_len =3D sizeof(info);
> +	char attach_flags_str[64];
> +	int map_fd;
> +
> +	map_fd =3D bpf_map_get_fd_by_id(id);
> +	if (map_fd < 0)
> +		return -1;
> +
> +	if (bpf_map_get_info_by_fd(map_fd, &info, &info_len)) {
> +		close(map_fd);
> +		return -1;
> +	}
> +	close(map_fd);

[Severity: Low]
Can struct_ops_type_name() read out of bounds in the BTF string table or
dereference NULL + 15?

show_struct_ops_map() does not check info.type =3D=3D BPF_MAP_TYPE_STRUCT_O=
PS,
so a reused map ID from a non-struct_ops map passes id =3D=3D 0 here.
btf__type_by_id(btf_vmlinux, 0) returns &btf_void (name_off =3D=3D 0), so
adding strlen(STRUCT_OPS_VALUE_PREFIX) skips past the NUL terminator.

struct_ops_type_name() also omits a NULL check on btf__name_by_offset(),
does not check info->btf_vmlinux_id against btf_vmlinux_id, and does not
verify the bpf_struct_ops_ prefix before advancing the pointer.

Checking info.type, rejecting id =3D=3D 0, verifying btf_vmlinux_id, and
checking name with strncmp() before stripping the prefix would prevent
these issues.

[ ... ]

> +/* Without a type_id the kernel returns the maps of all struct_ops types=
. */
> +static void show_struct_ops(int cgroup_fd, int level)
> +{
> +	LIBBPF_OPTS(bpf_prog_query_opts, p);
> +	__u32 attach_flags[1024] =3D {0};
> +	__u32 map_ids[1024] =3D {0};
> +	int saved_errno =3D errno;
> +	__u32 iter;
> +
> +	p.query_flags =3D query_flags;
> +	p.prog_cnt =3D ARRAY_SIZE(map_ids);
> +	p.prog_ids =3D map_ids;
> +	if (!(query_flags & BPF_F_QUERY_EFFECTIVE))
> +		p.prog_attach_flags =3D attach_flags;
> +
> +	if (!bpf_prog_query_opts(cgroup_fd, BPF_STRUCT_OPS, &p)) {
> +		for (iter =3D 0; iter < p.prog_cnt; iter++)
> +			show_struct_ops_map(map_ids[iter], attach_flags[iter],
> +					    level);
> +	}
> +
> +	errno =3D saved_errno;
> +}

[Severity: Low]
Will show_struct_ops() silently drop all struct_ops output if
bpf_prog_query_opts() returns -ENOSPC or another error?

compute_effective_progs() in kernel/bpf/cgroup.c aggregates up to
BPF_CGROUP_MAX_PROGS (64) maps per cgroup across the ancestor chain, so
__cgroup_bpf_query() returns -ENOSPC when more than 1024 maps match and
writes the needed count to p.prog_cnt.

Because show_struct_ops() only iterates when bpf_prog_query_opts() returns
0 and restores errno without reporting an error or retrying with a larger
buffer, bpftool prints no struct_ops maps and still exits 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215101923.1287=
4-1-jiayuan.chen@linux.dev?part=3D4
