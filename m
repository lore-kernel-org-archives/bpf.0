Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760545;
	b=MD2VcM7UhCPG5qbHyypbNH7TpaJmGeP3TFs1Qm/qIPzXcY5b+5a/Hysv8MxOFjfQ7zWT
	 XJJaBk4DvcvdDgSB1XFoq/KRAuTAezk9/ovFeT+jD/E6IXs/hnZHUarAxRTkSq1OVxUDm
	 cQR/emga0qSXB++RaRZkTKgmrK3f9KYpSW/wbWbTPHI1dNEYABEBbddYlazFopwSzmieO
	 P1w2yP/H3DPZ4I6jlJRpXFARRFqoYIy62QXUOI/97yyGwHPhjzUFMJ8k/u9TgttkgNpo+
	 YoTetWfpS7/JNRow/gCSh/xqAzQA0wpCl3tdy1MPqXjqUAGqVE7cp9u64Hmyi+w+oPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WsL3NLoJrLXTC5WBB2rIrl+b29wtqrMyfZ4ugEvlWTI=;
	b=SXDXjjbKkAhO8eruS2Di0sHvwKPeXsEjE8KRS6B53jkDPIA5//0TRQINcOLXOVo5b4bQ
	 02yRCRIc2GCKUEsuplTewl3aO35aSUs38AO+UTRv1UFt++IY+dGGpj5zTrlh7vXCYWnuJ
	 ip0LdR8HCaJhFnh0nyMKqOu1L9v3rF4PdVL/4jWwKo74BS+Jqb7ZHthm5PKwKtlyPC5us
	 gDscYh/sbicsPKfhn1pQljZNAne2oSXJMwmoKqhi0SamSgyZ8PlyD/xRI0/+pxPlz8Z00
	 pgZ+3O07DRAFkFh3sORTFqocqAUpsJ7p7jNLzrB4jbsyVsJ0ioXtPluARH9qbtWdVoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCGpGWNk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7F7606A680
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 20:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCGpGWNk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 316921F00936;
	Tue,  8 Dec 2026 20:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760545;
	bh=WsL3NLoJrLXTC5WBB2rIrl+b29wtqrMyfZ4ugEvlWTI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FCGpGWNkYlUe68uUjWGDXxJ7Zs4dNECaOj83YVlnWQSNnKyCEJSFtpklJNLsspl2d
	 EU4UPJonvSgjtd9Lb1UO10esnATcWQheyN228sEafBMtPpK62umVv2/cJUAcFw/eMw
	 dhXMv0raRxjLAWoTkuZCsk7uE6rWB4TJZk/nxHH7/+MBCDGlwuko5JU8xPq2rygcr6
	 c34ETDUb328xhVB4Xe6UDfGi1ju4VA3Gf7oUDsKdVrZbTljohzRoqLsnKftSX57EFi
	 S0prOInLitFokoPmsw76gM47RNsFLRP6cJMTdrVm/Yi3G59MtP09GH9G+UFIx1myZa
	 YVUzbeB3cHRBA==
Message-ID: <sashiko-outbox-257392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 7/8] net: kunit: test unreadable net_iov GRO
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Octavian Purdila" <tavip@google.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <8490002f235fae489d098db7349f50e683cd6d22.1796673102.git.tavip@google.com>
References: <cover.1796673102.git.tavip@google.com>
 <8490002f235fae489d098db7349f50e683cd6d22.1796673102.git.tavip@google.com>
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
Date: Tue, 08 Dec 2026 20:09:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: frag_list cycle and UAF in
  netmem_unreadable_test_gro_mismatch()
--

commit 0efc521e367afe5d418fe36612834084f578cff7
Author: Octavian Purdila <tavip@google.com>

net: kunit: test unreadable net_iov GRO handling

This commit adds KUnit regression tests in net_test covering unreadable
net_iov skb handling in GRO, and exports skb_gro_receive() and
skb_gro_receive_list() via EXPORT_SYMBOL_IF_KUNIT().

> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index 47f5dc0fa5cf6..eca578dcfa90d 100644
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c

[ ... ]

> +static void netmem_unreadable_test_gro_mismatch(struct kunit *test)
> +{

[ ... ]

> +	KUNIT_EXPECT_EQ(test, skb_gro_receive_list(readable, unreadable),
> +			-ETOOMANYREFS);
> +	KUNIT_EXPECT_EQ(test, skb_gro_receive_list(unreadable, readable),
> +			-ETOOMANYREFS);
> +
> +	KUNIT_EXPECT_TRUE(test, skb_frags_readable(readable));
> +	KUNIT_EXPECT_FALSE(test, skb_frags_readable(unreadable));
> +	KUNIT_EXPECT_EQ(test, skb_shinfo(readable)->nr_frags, 1);
> +	KUNIT_EXPECT_EQ(test, skb_shinfo(unreadable)->nr_frags, 1);
> +	KUNIT_EXPECT_FALSE(test, skb_has_frag_list(readable));
> +	KUNIT_EXPECT_FALSE(test, skb_has_frag_list(unreadable));
> +
> +	consume_skb(readable);
> +	consume_skb(unreadable);

[Severity: Low]
Can this create a frag_list cycle and double free unreadable if
skb_gro_receive_list() regresses?

If skb_gro_receive_list(readable, unreadable) unexpectedly returns 0, it
attaches unreadable to readable's frag_list and transfers ownership.
Because KUNIT_EXPECT_EQ() does not abort, the reverse call then links
readable back onto unreadable's frag_list, forming a cycle.

consume_skb(readable) will then recurse through frag_list, triggering a
refcount_t underflow on readable->users and freeing unreadable, after
which consume_skb(unreadable) hits a use-after-free and double free and
crashes the kernel instead of reporting a clean test failure.

Checking the return value before running the reverse call and skipping
the second consume_skb() when a merge succeeds would keep the failure
path safe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796673102.gi=
t.tavip@google.com?part=3D7
