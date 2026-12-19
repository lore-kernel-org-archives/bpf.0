Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797682557;
	b=AqjfGZNphiqV6A7wF3ePuotcIJYE5GfD6s9Ra27icEnsLW296SciKYzhk4fW5ktXdedC
	 f2moRdBqMyyysE16wL6LwcVZZZ4f5Eaf3w3qTtygYjKfC8shFTePXLAB/7S7JUKYkn+tK
	 OH8Ug2LrDNyDb3JR6WNNK8O3eanNEl5gW/4q/h5BHCnMYyy8d4+B0WeNBFgghAxKljoZR
	 YDiM3+h8xuizMqB7LoWYUr+vbeWJWfjDUbbW7Z8ZNp6x5Hqir40TyiJ5myD+QetSaQJs0
	 WRp4Mk89TL3ppImCY9zl1yPCNyD8IwQvuaa/+t4o9EOhLj411yMPNruRdoVqEp5wS5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682557;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KLbjtZifTctKMhi79uXTUw7pDHptxLzqV7GqG1d5q/o=;
	b=pn8OYnPlHB/OkK1kFUtDavO3P5/d6Xp3C36dkJv2R1ZBCKTwsy0d/T5ZjEOWdS7P1rzZ
	 qO1Zj1lx9SazkMzOGZCXvmWk21zKUA4BsvCAKEgJgJIKOwoi0qbfqDbAnG1noilW8lnGw
	 qaumAqYM4PzOtX+CC40rWlvfSXBDE+coC6VUE5Fp1eEqHe30bG7KseY91WZ+epGJ+xQid
	 e8x3IMwnDsqr7XZmfNRQ24hZbxCPFAonzFHq02j9faZAsmt0rUdq4SErpZbU0QErr6ZLx
	 pHeTi59IhU0RRj6Evo02QkMpa10mTqn2SUIn/GvxUe9/2T0ZxBEtD5XrJs6ENZpHFuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhwgXq5r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7C2606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 12:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhwgXq5r
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797682557;
	b=1eYMHjCoejvUz1ggv1JopP7TXsWKfzumlsakx7+A4Tqed+t8TgyN+4SUY2lxmQzaXcHL
	 CFyL9UsdE4Fg4sQj6EhTdKxcoe2ASxBqqzWclTYySbJ0PrIZpDIvkkazlfWvrihTEJU0v
	 8z7m4MbKArk7ZlHPxpyGTCq/pWJkBmDIH9f6kxyq8SPmBCfTpne9IXGQPfkJOaSvFljVD
	 X9f76DxQR1BGIyq0lkU/W4F3rN1+kx9xPqgKTMWRvtdRUu4FOEApVezfrm7hc+9NrQXrj
	 y8N82UprXjXOCKYxrDGjivWD/kzKwDscZpO82qC3Z2b/v2ZRQE/MQIlD4q7/BK5ZeYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797682557;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KLbjtZifTctKMhi79uXTUw7pDHptxLzqV7GqG1d5q/o=;
	b=DslzdWHLqmhgl+CXzPaRfB8ZAQDyd8EkCBgjwN0W4zPSmEDhSNokoZG9e2sACaZqAQxn
	 eNtw+cNSlxU020kxY2JNT3XSjDT7YNPYNm6sBdtqjN0OpWztYeOxPHh6hIdqrPudv7iDu
	 WZoZUl1FnLsVOhj68MEHErsW2G5osuuGN/2KH2Wzuv5ke/jMHwqjtpo+bLFAGTDscWmBW
	 +oHfJMnOFRqQcesqiXIKMHk/9nZTaMJka+CSudwN6QEg5xeMgS8ex6aPcA5B0F5U6hdxx
	 JLylXOd2EUdomftalrnRijP+VZQZOOsyt0cbEhxKDfMbhoWVTqvigV93f1nWWACbbfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B8031F000D9;
	Sat, 19 Dec 2026 12:15:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797682557;
	bh=KLbjtZifTctKMhi79uXTUw7pDHptxLzqV7GqG1d5q/o=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PhwgXq5rAcg4vW0nJ+bB11RH8mx4GCKiBLeO0yD4HxeSSEoQcS2SqbKI7zfrFeihk
	 CA7oNO8I048z7y0LgXQDkvz55EXe7wxZfkIoq5gXEbhLw5xkKqgp4qY8W4DjQCi0eo
	 G7pY63dhQ3zLDn/90u3630FmO8EVrZZiCZD0AqTHrtdnhtLTzBV1DOKMzB6sdSvYr6
	 NWgzNhUcJIyGBrMUzxcnVFHNNT2Ee0+OKpQYI4wyYRC+7YuvUCIhhIZ+/vX0RFC2VP
	 bX7Qv2H1zzzrEA4rsPvQZPYgBhowmOV91feDvb70bm8ytMebyKEOmJ2OWnMICbH9A3
	 w0Vjp5G3X4n3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F06FA55877;
	Sat, 19 Dec 2026 12:15:55 +0000 (UTC)
From: John Earle via B4 Relay <devnull+John.Earle.Blackchamber.io@kernel.org>
Date: Sat, 19 Dec 2026 07:15:56 -0500
Subject: [PATCH bpf-next v2] libbpf: Reject non-split BTF and split base
 BTF in btf__relocate()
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
Message-Id: <20261219-btf-relocate-split-base-v2-1-f430192729df@Blackchamber.io>
X-B4-Tracking: v=1; b=H4sIAHt1JmsC/4WPyw6CMBBFf4XM2lHa8HRl/A3Doi2DVKGQthIM4
 d+lGNcu78yZkzsLOLKaHJyjBSxN2unBbIEfIlCtMHdCXW8ZeMwzxlmK0jdoqRuU8IRu7LRHKRx
 hUTQ8z8siTUoJ2/VoqdHzbr6BHBs0NHuovhv3kg9SPogDuwukFUa1YfSjT71wnmwgWu38YN97z
 Yntzr+NJoYxpnWecJGwTMX8cu2Eem5v9ZLsUQ9Qrev6AYvkW9ECAQAA
X-Change-ID: 20261215-btf-relocate-split-base-88f27798549b
To: Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>
Cc: Alan Maguire <alan.maguire@oracle.com>, bpf@vger.kernel.org, 
 John Earle <John.Earle@Blackchamber.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797682555; l=1998;
 i=John.Earle@Blackchamber.io; s=20261216; h=from:subject:message-id;
 bh=LObZkE0PmYdZZg1FzGewkWBpvKZaV6JFedeisjeR1ss=;
 b=QXTQo0Ol3cwTsJm7TAKTmuXP2JXF6ctM9WzrOPO5wHQIQs9hEKU8Kil+gNieA8HfogWxbHNih
 wZPfCe/pOBgBeOQ+bpje8NUH+0BFcTXWMtaQ+FGCHiHS3qIFYFc2QCC
X-Developer-Key: i=John.Earle@Blackchamber.io; a=ed25519;
 pk=8/3O4pRk65ivk41y2BSa1u9/x8MvMcsIZaktS2alN9c=
X-Endpoint-Received: by B4 Relay for John.Earle@Blackchamber.io/20261216
 with auth_id=1894
X-Original-From: John Earle <John.Earle@Blackchamber.io>
Reply-To: John.Earle@Blackchamber.io
Content-Transfer-Encoding: 7bit

From: John Earle <John.Earle@Blackchamber.io>

btf_relocate() assumes that btf is split BTF and that neither its
distilled base nor the new base is itself split BTF, but checks none of
this:

- For non-split BTF, btf__base_btf(btf) is NULL and btf__type_cnt()
  dereferences it.
- For split base BTF, name offsets run past the base's own string
  section, so base_name_cnt[] and str_map[], which are sized by that
  section, are indexed out of bounds.

Return -EINVAL in these cases. kbuild distills module BTF only against
vmlinux BTF, so the kernel is not affected.

Fixes: 19e00c897d50 ("libbpf: Split BTF relocation")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: John Earle <John.Earle@Blackchamber.io>
---
Changes in v2:
- Fold patches 1 and 2, and also reject a split distilled base (Alexei)
- Drop the comment and the selftest patch (Alexei)
- Retarget to bpf-next
- Link to v1: https://patch.msgid.link/20261215-btf-relocate-split-base-v1-0-5d742a416c02@Blackchamber.io
---
 tools/lib/bpf/btf_relocate.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/lib/bpf/btf_relocate.c b/tools/lib/bpf/btf_relocate.c
index e55dd75f6..5ccff929d 100644
--- a/tools/lib/bpf/btf_relocate.c
+++ b/tools/lib/bpf/btf_relocate.c
@@ -452,8 +452,12 @@ int btf_relocate(struct btf *btf, const struct btf *base_btf, __u32 **id_map,
 	__u32 id, i;
 
 	r.dist_base_btf = btf__base_btf(btf);
-	if (!base_btf || r.dist_base_btf == base_btf)
+	if (!base_btf || !r.dist_base_btf || r.dist_base_btf == base_btf)
 		return -EINVAL;
+	if (btf__base_btf(base_btf) || btf__base_btf(r.dist_base_btf)) {
+		pr_warn("base BTF for relocation must not be split BTF\n");
+		return -EINVAL;
+	}
 
 	r.nr_dist_base_types = btf__type_cnt(r.dist_base_btf);
 	r.nr_base_types = btf__type_cnt(base_btf);

---
base-commit: a51416fc1eb0794444310c4573740dd2cae3a7cb
change-id: 20261215-btf-relocate-split-base-88f27798549b

Best regards,
--  
John Earle <John.Earle@Blackchamber.io>


