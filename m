Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880444;
	b=D4FyjHlt+OUvEVp/u8SU3xS/FXfb+c7xw2FyFNj24M11G5DBTjhoEaPfvB1X/EtiPaMB
	 VmbPnVmE7d9zlo4q5/FTV9lWwtYvrubowvzMsP/jzRuRiKckryIycMGDPtihmvbciGrkr
	 77NsAAz4p/Jm06FElxh7cJmQpJx/+D/dFMBJRadSfDyP/mjEw+QBOHxK03zM5MXtjHlFx
	 IqeX3VaohiD7rGMehqp6PL/TJ43HTcBt5wBk0GKfkGfYBDbJEt3qSd2cn+NC/CU6NK0Up
	 RB3Nfqoqn6FFpIoFsbpHaeRLahxch8yruDjedGjk+kVuRbyYpiLNn/DN5Mq4DlR0G1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EOy5kOy76hQ/ckjHm8DerEA7qaCrwGznfDX7vgi/8SM=;
	b=paYckIB77TSWypdE0cOjH0N0vYjwtN6pgo8dB17vz1Mqoxy8m/b9faEjXeiiZqcFm0b9
	 Aw7WDRrbGxK+JFMGlhAazzSAcvWR3VjFoYPdVc1/55Nx/boxC/8OnI2p7xns2nucOHMTE
	 LoDFKxNdC+ATgsXTVHP1Rebmxo3eKaf5bT2/o8n9neyUT7pv5d/+vTwfobDPZw8K6upWz
	 tRiSqSjN/VwAc/zkRVAGs8wRMDhnVgXczG4LZ/kki4E+S34iMMqny9hUchMT5VFjIn3LC
	 H04/kIQQ1TuMR/jLdVl3zAMoN3fV6qron/1YMVNYu+JcL1c3CH8RWbex7guVGdK9U2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQIIltKM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D66606A333
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 19:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQIIltKM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 073E11F000DB;
	Mon, 21 Dec 2026 19:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797880444;
	bh=EOy5kOy76hQ/ckjHm8DerEA7qaCrwGznfDX7vgi/8SM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lQIIltKM2TA75BH2jblJcwX2t6HhS6nQs/h2Hggi4YCz5MxWQch/tUvcPnC9/7Oyz
	 x01W9cmTRs+eArOEQiRCEudkT29ysXxl5HZB+Jr/yGNkw2WeGsjQ6lClJtXwEtRf2H
	 I/S5bgn09iIFntJ73JgvPcD+YJL2fAFSKBkd0sp0jDHPnkFmQV4/cvClIpZuTy1X/m
	 E49MwvHlhPfZRf9TTe/CUG5W8rNa10BOeZj+MgnAoYfEOcFcyXDB0zIUlFXni9DK+K
	 3ApJp1O/dD064r5CmA7pAwVsGSTvTS6B9XOrK8MgNzJUyq4OMYhHQrWxqEy1StxoD6
	 TOh5h0gLyo4gw==
Message-ID: <sashiko-outbox-282762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] selftests/bpf: Cover test_run csum
 validation after bpf_skb_change_tail()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261221171316.1184659-772-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-772-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:14:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: skb_csum_complete fails without prerequisite
  test_run.c fix
--

commit 3a20e286cfd39f0fdcc3a3ab4edddb8e456438bc
Author: Maxim Skokov <skokovmaksimevg@gmail.com>

selftests/bpf: Cover test_run csum validation after bpf_skb_change_tail()

This patch adds BPF selftests exercising BPF_F_TEST_SKB_CHECKSUM_COMPLETE
validation after bpf_skb_change_tail() and bpf_skb_store_bytes().

Link: https://patch.msgid.link/20261009174755.22026-3-skokovmaksimevg@gmail=
.com

> diff --git a/tools/testing/selftests/bpf/prog_tests/skb_csum_complete.c b=
/tools/testing/selftests/bpf/prog_tests/skb_csum_complete.c
> new file mode 100644
> index 0000000000000..919f24dbacd3d
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/skb_csum_complete.c

[ ... ]

> +void test_skb_csum_complete(void)
> +{
> +	struct skb_csum_complete *skel;
> +
> +	skel =3D skb_csum_complete__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "skel_open_and_load"))
> +		return;
> +
> +	if (test__start_subtest("change_tail_trim"))
> +		run(skel->progs.change_tail_trim, 0);
> +	if (test__start_subtest("change_tail_grow_write"))
> +		run(skel->progs.change_tail_grow_write, 0);

[Severity: Medium]
Will the change_tail_trim and change_tail_grow_write subtests fail with
-EBADMSG in this tree?

The prerequisite fix, commit 36edb1c7738d ("bpf: test_run: Fix false
-EBADMSG after skb leaves CHECKSUM_COMPLETE"), is missing from
net/bpf/test_run.c in this tree.

bpf_skb_change_tail() downgrades skb->ip_summed to CHECKSUM_NONE without
updating skb->csum.  Without that fix, bpf_prog_test_run_skb() still
validates the stale skb->csum and returns -EBADMSG, breaking both
subtests in test_progs -t skb_csum_complete.

Should that fix be backported ahead of this selftest patch?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-772-sashal@kernel.org?part=3D1
