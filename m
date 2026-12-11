Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996397;
	b=dbl13lbKwytQ3hiVf2rIO0tf1uIKFqEPc0Y9/04AShSR2+fjQPE3ibW/VrqIcISwqu63
	 Q4e8VxJac7TtWDPM9t3jfH1OugXsj86HvSZuOQKoxich4jD1U1mnMB3t6ARG5EAL82zv6
	 FW1zLeNMb3/gvYvIxJP45ONt2gVa78JHs8KQ14lzSge4MxjN1lme3vbFyreghgAKGQRXN
	 JqS7c1C+zAyGEQDCJxIYNGH8DheKf2A1BKO7krqE29ri8m31axn4o2V/q7LpyKDqhEonL
	 dkS3vBvXhl+J2jsPWw2sljmPHTa5JQFpkOrMUlMRQv9inC7Pm0RDqpTG6/DPLWyWKsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996397;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GdZu1F7BxvssBLxNh4XHIbxb+EWEskd8sBX1b4oqfKo=;
	b=YgLtium37YFJtfC5Xd1Il6JfcrdnItlyDLFoSfuPIs49HYyZbB8jiTDBuBpvtLHJ76BH
	 A/eXKXEtDRgRfTn4CiXECbmpnRJ9k1YBqERb1oR1wGPjsCWyLchi1nsGYFbWbt+DrpuW9
	 QTe0Pce2ZjGXs/2KpFOdjmBFvgGG2BED4B/WrtEbQcLGYK/ezpOgDUD2ME4c1LmPB3oS9
	 LYoyBIlKEh/5U5ZrSFpQHGBoK5JiI4UF8YbtUPyZGBrfMC4YJig0z28R6C/s9NvXev/ey
	 nX9ZPerLOCucnjY2tqsiATDbYasXcoEowWqhN5Zh9mDEr4QXLootxHP+vC+W7b0FDVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iW5qziNy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CB4606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iW5qziNy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DE8B1F0093B;
	Fri, 11 Dec 2026 13:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996397;
	bh=GdZu1F7BxvssBLxNh4XHIbxb+EWEskd8sBX1b4oqfKo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iW5qziNy2g20Tsuq1FHeEJNn4TAQx1PLptXPKaocE9R5qPzCNnPCOImWv4NIkZ7mX
	 fhrlDFQclT9T7ier9auLjBAC0rnBZALMBi27tAj7d6oROkdhXDtKjPKsu8iSBE7cYu
	 cTy78sKPaaeiLRuDFfAlJb8OSai5EeSMNmjRUepgoXqqKQTBRiZCaGNj6JEaXA6SOF
	 BfymNbn/h9VuQHc0OdJHUYSkzJqtqQ+RE3+Pt+aSbHgoZ7bpNJ33b9hI4068gFyA1e
	 L5kZ70UbeE2DqzPosVnfl76Ehwm48K9DOFMvLVCil5TxMJ9mUpuGH/qNrYKiMRe9Kc
	 1BUF8IF521cIQ==
Message-ID: <sashiko-outbox-263537@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 14/15] selftests/bpf: test XDP multi
 attachments
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolay Aleksandrov" <razor@blackwall.org>, bpf@vger.kernel.org
In-Reply-To: <20261211123044.4037985-15-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-15-razor@blackwall.org>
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
Date: Fri, 11 Dec 2026 13:39:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: missing release/acquire ordering in xdp_multi
  wait_for()
--

commit 317a0efa0657b3f1c81aad6a46efac7ff34089c5
Author: Nikolay Aleksandrov <razor@blackwall.org>

selftests/bpf: test XDP multi attachments

This commit adds BPF selftests exercising XDP multi-link attachments in
generic and native modes on a veth pair, covering ordering, revisions,
verdicts, link updates, queries, statistics, redirects, fragments, and
device unregistration.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_multi.c b/tools/t=
esting/selftests/bpf/prog_tests/xdp_multi.c
> new file mode 100644
> index 0000000000000..3272551666e81
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_multi.c

[ ... ]

> +static bool wait_for(__u64 *counter, __u64 want)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < 200; i++) {
> +		if (READ_ONCE(*counter) >=3D want)
> +			return true;
> +		usleep(5000);
> +	}
> +	return false;
> +}

[Severity: Low]
Can wait_for() and the BPF completion counters miss release/acquire ordering
on weakly-ordered architectures, causing stale reads of fields like
frags_len, frags_last, or order[]?

Pinning the test thread to one CPU does not ensure native veth XDP runs on
that CPU.  Bringing up xdpm0/xdpm1 without disabling IPv6 lets IPv6 DAD/MLD
workqueues transmit on another CPU and schedule rq->xdp_napi there via
__veth_xdp_flush(), while send_frame() returns to wait_for() on CPU0:

CPU0 (test thread)                CPU1 (xdp_napi)
send_frame() -> veth_xmit()
  (rx_notify_masked set on CPU1)
                                  xdp_frags_b()
                                    frags_len =3D len
                                    frags_last =3D last
                                    __sync_fetch_and_add(&hits[1], 1)
wait_for(&hits[1], want)
  READ_ONCE(*counter) >=3D want
ASSERT_EQ(frags_len, mtu)  <-- may read stale frags_len

In test_xdp_multi.c, run() and xdp_frags_b() publish completion with
__sync_fetch_and_add(&hits[idx], 1) while discarding the return value.
Clang lowers a non-fetch atomic add to BPF_ADD without BPF_FETCH, which
emits a relaxed atomic (such as A64_STADD on arm64) with no release barrier.

On the consumer side, wait_for() polls with a plain READ_ONCE(*counter).
When it succeeds on the first iteration without sleeping, callers such as
test_frags() and test_chain() can observe stale frags_len, frags_last, or
order[] values and spuriously fail.

Pairing __atomic_load_n(counter, __ATOMIC_ACQUIRE) in wait_for() with
release-ordered updates (such as a fetched atomic increment or an
__ATOMIC_RELEASE store) in the BPF programs would close both sides.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211123044.4037=
985-1-razor@blackwall.org?part=3D14
