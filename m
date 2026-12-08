Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734703;
	b=iuHoVvJ117PGItDqiRmtARlweUJstXB1Pn+AH7T2mJCO5EKgDHPHV8us8OT3fP05jDKl
	 O/mGGN471rhYspzI/r2DIsNmHhDxS/QznKOoqJ7RDtwdWadNiCznbvxwY0M9K2ju9xPB5
	 dZCsp9GmGEoO2DAfsu4LhAJpto0aFTomKlzdD/yVqr7JapSnOCih4m0oyTmIlIPYw7QU8
	 ZpExxHInr4sFXGJk9MofN7m9jHUYKXp/SyGauzFhjGVWJ/myjtjeh2I9b2L1zL3ButwZ9
	 3SSMbGec8ujr0cW0cgKdzmIplVDhO4ytfGIAa3fqEjsMbv+xAD/cPl1BgbySsWgo8VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734703;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7yecBiAwPMVjaKfx4+UqBrCDIGZrbhnJGPqjmBeOHO4=;
	b=o8evunvdCLHUwcEWaf1n1eYrJqlLnPRRs0hqTFfO/siOmqGVONFtU2bfRYcYCyyJmtZw
	 JJOkRclfAnzn4iTM5E++O53noFzMP3qGLOaz6w67Tl/Cr5R+5MTSo3mEhZ1cJ0wNDlJvt
	 ZpXE1BNuL6Bj5Mwge3qORnv6OsNcWn8Gbw/FlHrrKnfT03rsy9od6jahEBcLBXyBVrCis
	 NdFjJaP3XTYmfmrpTDCTeL4hBpfmivc/MVY9DgJuYl8Mum4UbGviyhPTJCBvp2kJhCG2L
	 mG6QyaKFJIUcGBaluAzc2GCRIiiBjsHgExafPQqmUfH05q+Z8mThvUTIScq07NTSdag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUPVDzO9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C27606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 12:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUPVDzO9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79EEA1F0092B;
	Tue,  8 Dec 2026 12:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734702;
	bh=7yecBiAwPMVjaKfx4+UqBrCDIGZrbhnJGPqjmBeOHO4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QUPVDzO9x7ZWpA5FpJG9Np6Qw5wanlHe+/Pe9FAmOhymHXcJxikSCcmmWHLNynPL3
	 XAs2w9YblMA/p7KAgrQqIYhk3pD+fhvIdp4fqeFQKsiQC2cnUvVCut7Awzvxc5K5xF
	 ccxhCZAsZkjfv/Utz+ZZQnCiG1GRnUAP8JzCiBrz2txKKTtbYHMqWInZlGpP3ysVS8
	 LsO+9p0Iq/dM2naH+GYKB4tfFML+dMqOuAdgh5pnmHzSiF7+VwiHSYCFL7wCa3R2ie
	 mwXuBi10+51SylKNqCHRGvg0dB7Foij6piPJNT2q8+n1I80tLAVYU8uWLcUn4J/np+
	 qOGJO+/Qa5z4Q==
Message-ID: <sashiko-outbox-256550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 06/10] selftests/bpf: Test passing metadata
 to kfree_skb tracepoint
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jakub Sitnicki" <jakub@cloudflare.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-6-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e@cloudflare.com>
 <20261207-bpf-meta-gated-tracepoints-v2-6-2a3082d3420e@cloudflare.com>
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
Date: Tue, 08 Dec 2026 12:58:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/bpf: misleading skb_ext references in new kfree_skb
  test comments
- [Low] selftests/bpf: unused autoloaded cgrp_meta_write_once() and
  write_once_done
--

commit 3121f7d2c867bb6f4145eb0d03fed15be0116200
Author: Jakub Sitnicki <jakub@cloudflare.com>

selftests/bpf: Test passing metadata to kfree_skb tracepoint

This commit adds a BPF selftest that tags an skb at cgroup/skb egress,
sends UDP to a closed loopback port so the packet is dropped, and reads
the stashed metadata back from a tp_btf/kfree_skb program.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.=
c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> index 4d2ae0cb813cf..8669753cf5456 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> @@ -1190,6 +1190,90 @@ static void test_skb_trace__tcp_ingress(struct tes=
t_xdp_meta *skel, const char *
>  	netns_free(ns);
>  }
> =20
> +/*
> + * Test skb_ext survival until skb free: cgroup/skb egress -> kfree_skb.
> + * Send UDP to a closed port. The packet is dropped, triggering kfree_sk=
b.
> + */

[Severity: Low]
Should this comment and the three new comments in test_xdp_meta.c
(cgrp_meta_write(), cgrp_meta_write_once(), and tp_kfree_meta_read())
refer to stashed metadata instead of skb_ext?

The test stashes metadata in meta_map keyed by the sk_buff address and
tags the packet with bpf_trace_skb(), rather than using skb_ext.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/te=
sting/selftests/bpf/progs/test_xdp_meta.c
> index dfaa181e1cb67..8fd45bbe54242 100644
> --- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
> +++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c

[ ... ]

> +bool write_once_done;
> +
> +/* Write skb_ext from cgroup/skb egress -- only the first matching packe=
t */
> +SEC("cgroup_skb/egress")
> +int cgrp_meta_write_once(struct __sk_buff *ctx)
> +{
> +	if (write_once_done || !is_test_packet_tc(ctx))
> +		return 1;
> +
> +	write_meta(ctx, &meta_map);
> +	write_once_done =3D true;
> +
> +	return 1;
> +}

[Severity: Low]
Are cgrp_meta_write_once() and write_once_done unused?

test_cgrp_egress_to_kfree_skb() attaches cgrp_meta_write instead, and
nothing in the series references either symbol.  Because autoload is
enabled by default, test_xdp_meta__open_and_load() still loads and
verifies cgrp_meta_write_once() on every run.

If it is meant to be kept, reset_skb_trace_test_state() does not clear
write_once_done between subtests, and cgrp_meta_write_once() sets
write_once_done unconditionally even if write_meta() fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-bpf-meta-g=
ated-tracepoints-v2-0-2a3082d3420e@cloudflare.com?part=3D6
