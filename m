Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797381268;
	b=nW28PTekyYDrHAyERMhd+SuTwCzL2ozDUMmgZGm75eYS2EIHELuWO9W2gZqCw92oSuki
	 EtJ6dEsFzD/KpObd6uRACUZz4MEs0fspJ2iHub5habIDjFBEHeEF2lSwz9vF5JR2XFEIw
	 iAyCtSqqKAeDTWBFFeQXkejsfaBISjz181cJxDEruFX9yHbceVtB1F/lUrlq/LylZoI/I
	 /lAVdKPY6KiYLxCy9Y3L2X9F7fVk9JAOt7Xqxd0daQyGNI32EnxocScWcHTfWycFI7uLO
	 oU7Ra5Y2DNX6SzW46LUnfRpy5f99QgUUx/0eeVJ35THPSf/dp6ycPQhkEj5f4E8HYHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381268;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gdZvDipAXkzzKeeRZrTuL3/Uw6dmWU7knHz6hgKKYTI=;
	b=NGtOAa0m5FL/NrSGuB+VQQwVZkbudY3DiYVsqsw7oU9dhS2+n2qY256xQR2tw9I11nNR
	 8ZL1j8t3NjtaAMuKwh8CCfFCCI7VIROTQECmmUIdNrhLHQI5EkkPRsLrxLzSLtGUH52Or
	 hzrOj6lvO+6u5KDdGIiaJPt/5diC4Mu51urOlx1sRndOdcpH0Co61pjetYz/1IzvEMllN
	 dDAPSz5FQsJjP8akX9Cl/z1gSiN5woHs4ryA5/WD9oCPzYV2nLbuh3bbdYy9LKHVs/nZ4
	 ZkF73gP9jKdBfTHe8lhv0+hJq+UXXGYjdE8vZmW0oWhrsHMoqhIhTHJl+tX4rGCOjyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4D0UUAA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A33A606A324;
	Wed, 16 Dec 2026 00:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4D0UUAA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797381268;
	b=TM6FQA5mC9oQ7aBsSf/kgZVqWvlR0evHZdXC92Y1i6SvfKcZw7JEox+E/gcSaB1KgDsZ
	 UZWITfXWvh7FO8i1K5531qTvIfEnUgjbSZgANhMQlvcwWwbuGVgJVKuM4JQ3/BmVfyYnE
	 zfOjXW/pahiSOfeXQqjde1DepFbdyI9L681p0DnLCeyiOvTV9osJbCbHu1/dQ0wykaWHM
	 06mv7FsW8Ltu4oJWLZed1Idon3eIqaH/fEsesXaOgAxWsmetmzqXHlb5Z0/4aPyumDIh1
	 DXsDDIfenHihkMxLWcr3Pein1EWDRTZQI+HwCbkSxfv2a3ddtVvdyHy3STaE6729isA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797381268;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gdZvDipAXkzzKeeRZrTuL3/Uw6dmWU7knHz6hgKKYTI=;
	b=jrVvLiPL54zdtB+ghV44fhrj2tS7kKKelSBUnlamYfYQUu6XPSCcUufyinuojwM/tHt2
	 hmJSPV7OHUO8g2Uh0m3Gk5+y3Iu8UamebhB9joJH+LmlfXuZMCphqC1XqzGktmXHUfw0K
	 QNM1be0BrPMkGbCxpYys1tMQqu3UJ+78RrDYgpukl0ltcGH9vS+ZwxO8Nxr6L6BfqwEO4
	 DYlk6braVCZW2rmN9uMNtVPVaNca4x8vtdQHqzisgfTLP0DgHj0XbRdGAito+XRF0Nd7W
	 CdUBuZab5He8wt3HxXMW7lIAkGy5QkGikniULPX8SUGBkwEn5nb6EaLYWYp5rk6g1aA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7C1D71F01562;
	Wed, 16 Dec 2026 00:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381268;
	bh=gdZvDipAXkzzKeeRZrTuL3/Uw6dmWU7knHz6hgKKYTI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c4D0UUAAWM7rRQG5ZQlz1kyk9+DX9wHnPXuBfb7ub6vUM7cSfv/OGLORcnv1za7b0
	 pCHMveoTdtPSz4DyZ2e+W6jYyRtAJDGnJWZfVz2PVqLJkMdDryZvjQd0YzOFDCI/Gw
	 7EbtdLLqhMJpppJ6USv/uNR5zxfDUH+aOXpZWA6SO1OEK57mSp+LFu/HXkOYvalguU
	 kP9X3R3C58Dmhba50RzrCvLYS0KaVgEo8W1O5l4T+QP44XuGt/0ywQeLeNFHR8BtYI
	 5b5w4+8EAJQrodC/bdD7zpdf2dCqt+oKLIpcp3ighsDss6dWMq6YgxWgE6wyttCrQP
	 +VIP/Rlh92NMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 092E8543F8;
	Wed, 16 Dec 2026 00:34:27 +0000 (UTC)
From: John Earle via B4 Relay <devnull+John.Earle.Blackchamber.io@kernel.org>
Date: Tue, 15 Dec 2026 19:34:18 -0500
Subject: [PATCH bpf 1/3] libbpf: Reject non-split BTF in btf__relocate()
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-btf-relocate-split-base-v1-1-5d742a416c02@Blackchamber.io>
References: <20261215-btf-relocate-split-base-v1-0-5d742a416c02@Blackchamber.io>
In-Reply-To: <20261215-btf-relocate-split-base-v1-0-5d742a416c02@Blackchamber.io>
To: Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, Shuah Khan <shuah@kernel.org>
Cc: Alan Maguire <alan.maguire@oracle.com>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, John Earle <John.Earle@Blackchamber.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797381266; l=1331;
 i=John.Earle@Blackchamber.io; s=20261216; h=from:subject:message-id;
 bh=entMjJZDTXSNm+J4bUHDVOCz+wuXtFPI93hA3hgH/84=;
 b=H5LxxZ2Ek5YktDPI4OmeE6c+Ma8kx+3o4GcEaBRgSqycjtNvjCC5KSElMRgSilHYJWxuA5b+y
 hw+L9VMUOgBD/8gNrmMmBMboGiqPJmlAy3lQfmvBzGEC8OPMhiB7x76
X-Developer-Key: i=John.Earle@Blackchamber.io; a=ed25519;
 pk=8/3O4pRk65ivk41y2BSa1u9/x8MvMcsIZaktS2alN9c=
X-Endpoint-Received: by B4 Relay for John.Earle@Blackchamber.io/20261216
 with auth_id=1894
X-Original-From: John Earle <John.Earle@Blackchamber.io>
Reply-To: John.Earle@Blackchamber.io
Content-Transfer-Encoding: 7bit

From: John Earle <John.Earle@Blackchamber.io>

btf__relocate() is documented to take split BTF, but btf_relocate()
only checks that btf's base differs from base_btf. For non-split BTF,
btf__base_btf(btf) is NULL, which passes that check, and the next line
calls btf__type_cnt(NULL):

  ERROR: AddressSanitizer: SEGV on unknown address 0x000000000068
      #0 btf__type_cnt btf.c:837
      #1 btf_relocate btf_relocate.c:458
      #2 btf__relocate btf.c:6653

Return -EINVAL when btf has no base BTF.

The kernel only calls btf_relocate() for module BTF that has a distilled
base, so it is not affected.

Fixes: 19e00c897d50 ("libbpf: Split BTF relocation")
Signed-off-by: John Earle <John.Earle@Blackchamber.io>
---
 tools/lib/bpf/btf_relocate.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/lib/bpf/btf_relocate.c b/tools/lib/bpf/btf_relocate.c
index e55dd75f6..250760b13 100644
--- a/tools/lib/bpf/btf_relocate.c
+++ b/tools/lib/bpf/btf_relocate.c
@@ -452,7 +452,7 @@ int btf_relocate(struct btf *btf, const struct btf *base_btf, __u32 **id_map,
 	__u32 id, i;
 
 	r.dist_base_btf = btf__base_btf(btf);
-	if (!base_btf || r.dist_base_btf == base_btf)
+	if (!base_btf || !r.dist_base_btf || r.dist_base_btf == base_btf)
 		return -EINVAL;
 
 	r.nr_dist_base_types = btf__type_cnt(r.dist_base_btf);

-- 
Git-157)


