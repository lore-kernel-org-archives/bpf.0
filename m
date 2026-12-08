Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688831;
	b=WZkSkqJSOKilMGvLYrd2l7B8ocf9PY1nzw5QsjU6pJvUzgp5gFe5ylqBjZm3vUBEL+y6
	 l/DQ4fq28722yd3Zn0I1iykrlXQoXhy+UQvIkaEmCoebi+0rGQ92CQmWn9xjQRkRo7xxZ
	 RCU4kOzecfhTGtdvuSRDLhtEbMMqAOzHY6vnrkeVlqOmeg5JJjFZMt0L0Ash4q984OLQw
	 +6e1lYMjmCpdfwjXkzl9SxPEOs1QDBdM1lAktlfl2qFqIAq6UP2GpeJeUNrd9ZTqkcwh2
	 rUn0sQlJPYKFfbbtzIa96B0jtVprAMJTn51hdT/OGucTFpEKFj1OHPSsHRkVlh6647Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688831;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=zqYSIB9GVLVu5IEaMVtp14PxV01kUkPVzwivDYz/Edc=;
	b=O267uMUNMaCDe24ZFLpS2Fww+p7iDu+RVQual8idqLkdpq6g1WaSAizWHRmiVWjqpxFw
	 b5w9InkYclQeFAXZeYQjbe918VJtRGgkQdI+C4+xYCOJEjeOTuR3bLdKCdCOHXYXWErQV
	 ygAqdXydIRuw4O5bSkUP+7rAg6SushKlbzDcznkxvRytjCpP7fr3Dic6P1x50nTh++UZa
	 EOF14VNaM18t1QYo4h677d2oqehY3MMTmiEka5tEwA4pTNPcIqJRJ5sGjNPuDGKhl42oc
	 USM8LuLGKXQwnr07QPeAHJ1Yqhe004N2N4czbjU0WgGF6eIZfbCbtrXK3IcQ3XMAPmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wo3yi6l4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FE8606A31D;
	Tue,  8 Dec 2026 00:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wo3yi6l4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EA4C1F00936;
	Tue,  8 Dec 2026 00:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796688830;
	bh=zqYSIB9GVLVu5IEaMVtp14PxV01kUkPVzwivDYz/Edc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wo3yi6l4W3jShswkqhBSkMSszjRJwDJWmLKczdWPB7u1Ne1Pgd5RbiaXXSwgqaIyS
	 0O/aAckO0LTLm86H/2xlZWg/MEgv/Appx52GyJGD9grLFAr7jYYgacURcjWSffzDsU
	 XNlfFZaXovHp/d7Oy+efC+Ge+PGKBX9hnYvbPdFzFwEVd230f7/CN1p49XT3YIjfuw
	 U71QbSm+CNAcBFPBTznRQxJYCWzGSD0g2koG9OjVtmZNUlQegzJYy8/1ZSOmQL0Z7I
	 wZv3wFSNefYImy+qzIlzKU5Uei8G/uTn7dQtFBuKSHxCfV9zn5hXJPcG9S4NYW14yP
	 B0bNj5mGMZFqw==
Message-ID: <sashiko-outbox-255442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 08/12] selftests/bpf: Load the NIC drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207205900.4033348-9-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-9-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:13:49 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/bpf: MAP_FIXED arena mmap in bpf_nic.c breaks ASAN
  runs
- [Low] selftests/bpf: test_bpf_nic() creates arenas in parallel test
  phase
- [Low] selftests/bpf: test_bpf_nic() skips silently without a skip
  reason
--

commit 6c59ee3a726b19a491f212641e392d2178178a66
Author: Alexei Starovoitov <ast@kernel.org>

selftests/bpf: Load the NIC drivers

This commit adds BPF selftests that load the igb BPF NIC driver and
verify that the verifier rejects invalid bpf_nic_ops callbacks.

> diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_nic.c b/tools/tes=
ting/selftests/bpf/prog_tests/bpf_nic.c
> new file mode 100644
> index 0000000000000..1e6d6414fbebf
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/bpf_nic.c

[ ... ]

> +	bpf_map__set_autocreate(map, true);
> +	ASSERT_ERR(bpf_object__load(obj), "load");

[Severity: Medium]
Can bpf_object__load() here and in load_driver() break ASAN runs and
clobber existing mappings at 0x100000000?

Both objects inherit the arena map from drivers/net/bpf_nic/progs/driver.h
with map_extra =3D BIT(32).  With standard libbpf (non-gen_loader),
bpf_object__create_maps() mmaps it with MAP_FIXED at 0x100000000, inside
ASAN's ShadowGap on x86_64, and bpf_nic is not in DENYLIST.asan.

Since the test never accesses the arena from userspace and the map sets
BPF_F_NO_USER_CONV, calling bpf_map__set_map_extra(arena, 0) before
bpf_object__load() avoids MAP_FIXED.

[ ... ]

> +void test_bpf_nic(void)

[Severity: Low]
Should this be serial_test_bpf_nic() instead of test_bpf_nic()?

Both objects create a BPF_MAP_TYPE_ARENA map (~512 MiB of KASAN shadow
each), so running this in the parallel phase of test_progs -j risks
tripping the OOM killer on KASAN CI VMs, as fixed for other arena tests
in commit a14f9ba080c1 ("selftests/bpf: Run arena tests serially").

> +{
> +	int i;
> +
> +	if (!supported()) {
> +		test__skip();
> +		return;
> +	}

[Severity: Low]
Could this print a reason before calling test__skip()?

When supported() returns false, the silent skip does not indicate whether
the object was built without the required clang cpuv4 features or the
kernel lacks CONFIG_BPF_NIC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207205900.4033=
348-1-alexei.starovoitov@gmail.com?part=3D8
