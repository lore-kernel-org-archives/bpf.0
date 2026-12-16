Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460606;
	b=nmmsCjxQO0PyCblZXOMV6ALfAXNK785J9DrMHEzXNUGmKnBwQDd4Rwlid4FaMHi5dXpw
	 xMMc1zj5nWRozOI8ptWg7cg2ziieUFGtTmSeo7EszM2bYdGKvi7Kw6Px1yzvZN2vqdlVE
	 FWdRrQ24QUdXc9UeU9lJ7ovOuaEmhV9K4qXaHYtYX0rCx+xioi7zoEnb2yt7mWRRlCeM+
	 NLz5Dtvf2WewQUjyOR04w2Ey2ZnJt53+xoAxTMhluBAW+6TJuCX3dZ4pyqiUsx72Y3gUS
	 f4YoBdumibDU92+O7PLAsVlKCNJQQYmhYZjFkQefoogQfnGHt6xG7msX3rgE1OtdsXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460606;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ca9DHRbdjfTVjg84CTW1WqovB46m/5gZGL4lRdWWDaU=;
	b=kDpfqpprDVPM8jl0Ys3/lWprCBqOEdm4Ug+xVuIF7nCP3GnQu38uKmqwZiBUP6040vKj
	 roZZW+HgKlx8F/zgXVvwYZLsFuubkFyHv418tJvVSA97WvFQPaNaClh1cVuWbzB+eOUJT
	 VwYgRys4KNCKM0pJZTPFReTRooHC6gBLYgyHMvlAW+KoJ7RAZkDOj32mOjzw4e0rANCaI
	 XEXSrgO/aMns6Gi5FTi/yKxQuSl1c9kPhVtjnmEvUde3qU7gIUZXedsHVlpnjS4+2JARQ
	 nGIug9qlb83/4FWi9JKacYpeTYjVT1Qav/lO9thyjeZQtiGwKcMqkl44vY2SosOp/IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xluEBc04;
	arc=none smtp.remote-ip=91.218.175.251
Received: from mta0.migadu.com (out-251.mta0.migadu.com [91.218.175.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC382606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 22:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC382606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xluEBc04
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Rk17/Iv9yoILgq87w1hxiujYM+SKrQPeZm4/+0xYEVg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797460603; v=1; x=1798065403;
 b=xluEBc04jzHeuhUxE7PWj8TOOTBRXXnDOk1KyaGrdF3v91goDgmr7dksnSiZ8+/uwPRXLR3D
 ebl0LhH9AYs+vb+NXhIfFTThJYGNUenY9Nw+Rt4wMJNL9zhzA6A00xxek1EdqGV2GsTyb+qGs6D
 UpB6cHnUToYaOP1w8+DF0cqw=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 987f43d43cdecd66;
	Wed, 16 Dec 2026 22:36:43 +0000
X-Mizu-Trace-ID: 987f43d43cdecd66
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	andrey.grodzovsky@crowdstrike.com,
	jemarch@gnu.org,
	david.faust@oss.qualcomm.com,
	Vineet Gupta <vineet.gupta@linux.dev>
Subject: [PATCH bpf-next v2 2/3] libbpf: Reject a map-in-map slot that holds a map not created
Date: Wed, 16 Dec 2026 14:36:22 -0800
Message-ID: <20261216223623.1795514-3-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216223623.1795514-1-vineet.gupta@linux.dev>
References: <20261216223623.1795514-1-vineet.gupta@linux.dev>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A static slot can hold a map that has autocreate turned off. That map
still has the placeholder fd from open time, and the kernel rejects the
slot:

  libbpf: map 'outer_map': failed to initialize slot [0] to map 'map2' fd=8: -EINVAL

Check the map before setting the slot, and say what is wrong:

  libbpf: map 'outer_map': slot [0] map 'map2' is not created

A map set up with bpf_map__reuse_fd() is not created by libbpf either,
but it has a real fd, so it stays allowed.

Suggested-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
Changes in v2:
- New patch (Andrey).

 tools/lib/bpf/libbpf.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 7cf7985c3082..e9131190acf5 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -5750,6 +5750,15 @@ static int init_map_in_map_slots(struct bpf_object *obj, struct bpf_map *map)
 			continue;
 
 		targ_map = map->init_slots[i];
+		/*
+		 * A map that is not created still has the placeholder fd from
+		 * open time, which the kernel rejects with a less clear error.
+		 */
+		if (!targ_map->autocreate && !targ_map->reused) {
+			pr_warn("map '%s': slot [%u] map '%s' is not created\n",
+				map->name, i, targ_map->name);
+			return -EINVAL;
+		}
 		fd = targ_map->fd;
 
 		if (obj->gen_loader) {
-- 
2.53.1-Meta

