Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623716;
	b=4qELR551LdVCvxw+GrTCgrrcmrurt/U7M8Pa9NsiKRudGyM1iJU7Hcu1ab/HAK2IIATu
	 0neHWpjM4IKOeH17drZ2Er4BZ1mauD4Dk0Ms3yptlr6IPcm3XFI+sJ3bMMO7Qr2aE+v8x
	 phMsGZ3hIVk3wDf+1BAgF5pf3P5B0pnB8yqs8yLhSpcUYCw5NJEJ2fLvOqvlOirURaBMy
	 nJ72SA/8sK91g6EkURobIKBt9Zqoq6Q11dVMBXitkudXMBszFLAqO74UmPJUu/z5Udrwr
	 FNKYoAPcC9dYLHHyTbbU+tJcycXD3vUJbmBj7N2n4N2clkVDiaGrP9JyQva96vCzzQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TEy7Hx897FkfZD0EU4IA5Dl02FR0U9OR/O9QlqkU7Jg=;
	b=3kB8I1LXJbYoECywvKBxALRJ0Cq3lCvrdyD5gK5ZKdCpLSzU8puAzzNr2GXU5s2NswzO
	 VtJrEwkd+7nIIMaBW83P6ijnxSw9CoFw5qce/2o+Byzc0+irBDMUKT5VXJONIqfHU+SGu
	 wrkvUtXon2vcq8dj0c4nB/RJFkjStFcXRfmJ7MNSatX35YJDdn2jjoxyKRDzNHC5phTwB
	 Z9zkpDL5S6RPI7ceCQEKjzrRkAdR6U1Shv9Pr3j862LBp+PMpPeXs0Xi4Rnq5UWc0IzWU
	 Ykj0JkGu9IXqNdDsewcOaUqKu4Fwyc5+v0ydnvQFvBO8tKeY7g20DzQk1khCA1LM8tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDA2DXy7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB4A606A683
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 09:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDA2DXy7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 561031F000DB;
	Wed, 30 Dec 2026 09:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798623716;
	bh=TEy7Hx897FkfZD0EU4IA5Dl02FR0U9OR/O9QlqkU7Jg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KDA2DXy7iklyFq10GslyV6sItwSSDPLOyeNu/Lc521dCNf+VDX80G+qLagPHpV5Jr
	 z+FxKf0AIPeWaHVaXNRqIb3D0IiW/LjLOBTTgfFBDeMn2bUsvMa1Sr3Hd8e9RLdWk6
	 VUiL0RkAskMo1gIphctyAz2S4hTDhMfqfLTbLHSCB4VRjelvQBfdMQhVkiw9+Kh/WD
	 +enIn5PMpuTVJpSUupEQFX6s6j1jNCa1VdNHSEeLJQ8AZHFooyoe4b9+Aq60bFkni6
	 XF7Fnb+LesB4Cz6suBb6oPkdlfTDWouWIaVg7i3TCkIwGwFai2GmIVlxTDvha2YA5O
	 LGeneQl03OAmg==
Message-ID: <sashiko-outbox-292628@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v11 6/6] selftests/bpf: Grow test_run and generic
 XDP frags after a test run
Reply-To: sashiko-reviews@lists.linux.dev
To: "Slawomir Stepien" <sst@poczta.fm>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261229094117.425334-7-sst@poczta.fm>
References: <20261229094117.425334-1-sst@poczta.fm>
 <20261229094117.425334-7-sst@poczta.fm>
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
Date: Wed, 30 Dec 2026 09:41:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: silent test__skip() calls in new xdp_adjust_tail
  subtests
--

commit c75bec12779b4abaac866d3026532090c8372ee7
Author: Slawomir Stepien <sst@poczta.fm>

selftests/bpf: Grow test_run and generic XDP frags after a test run

This commit adds two xdp_adjust_tail subtests to verify frag_size handling
for test_run with ingress_ifindex set and for generic XDP on lo after a
test run.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_adjust_tail.c b/t=
ools/testing/selftests/bpf/prog_tests/xdp_adjust_tail.c
> index 43264347e7d77..c7c803fd9241e 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_adjust_tail.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_adjust_tail.c

[ ... ]

> @@ -355,6 +359,135 @@ static void test_xdp_adjust_frags_tail_grow_64k(voi=
d)

[ ... ]

> +static void test_xdp_adjust_frags_tail_grow_ingress_ifindex(void)
> +{

[ ... ]

> +	if (getpagesize() !=3D 4096) {
> +		test__skip();
> +		return;
> +	}

[ ... ]

> +static void test_xdp_adjust_frags_tail_grow_lo_after_test_run(void)
> +{

[ ... ]

> +	/* larger than the head generic XDP copies the packet into */
> +	len =3D getpagesize() + 500;
> +	if (len > (int)sizeof(payload)) {
> +		test__skip();
> +		return;
> +	}

[Severity: Low]
Should these test__skip() calls print a reason before returning?

test__skip() only marks the subtest as skipped without printing anything.
On kernels with non-4K page sizes (such as 64K), both subtests skip silently
without indicating why.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229094117.4253=
34-1-sst@poczta.fm?part=3D6
