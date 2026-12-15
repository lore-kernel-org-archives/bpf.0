Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311095;
	b=u1Y8tzDww93ae081lrsSqdSrYr/Itt7nF9+2Hksx8c8RKcASYAGE1YSmpwpz+b2jilqF
	 172M6vpU6SI+R4ByziWOwUB+od+X078eKFyffp36yWI6eVavZNtwfUlTpwG0gWdFwSygJ
	 kLO/8GBjjwx4GHrVwnbsRgzZbxIOOJl4cRrRA1co8Ll5sfHxvlTezyMgIwczgIOnTIy6Y
	 ZfovsxvftnIpAFfXVzEOillYIK3rea9lfhaHOxWD0OEbg1uDRcNjsBNbkbnmfHwhXYvmG
	 tHB3dHOOFxcHSnFqs4xJ+pcyTy6H/+8fh15LRao7lTcWmQuHsjedVqBzbslGzG1McmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a8QPpsE/AfKaLSCSHsQO2kEkll+LCiXexJ5kykDJL0c=;
	b=q8WIcamVkgBZHv+yX3vHemoD2OU4JkcOhsva8Hn+l0A5zNJDDiz6sYo8HoA3UJJuJ9jH
	 8oHUBr8PSkE4EEI9aziw7ivgcEuFEFk07whx8qIpthENc6NUJe78pL+hVQVzyK+uWgJcr
	 aVmq0+sA2+qFNSNhjGBaFZbELUgiKFwtccjhk4nfeqYMQftukcnDUHeepKKF4FHsb/p40
	 mqdCT5m1LQ1mbRkmwCaDm7QeiMeDZkW/q7Ivin8yv+XYbH3JdiIKjgTX73qCFXL+RGgmt
	 omWDoRF0DDtQoe3uk42uI/xZIEte6NP3D6Yno02yd1XSga+athKCr3zHewZVDTN59Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAzdecMx;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A14606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 05:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAzdecMx
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f402a5e13bso2129835ad.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 21:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797311094; x=1797915894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a8QPpsE/AfKaLSCSHsQO2kEkll+LCiXexJ5kykDJL0c=;
        b=OAzdecMxPOqrxAXczhfyyETVdrLu/aNO24fcK5QaxxfHfSD7f25wB6HSVE8wyxgZn4
         wL6XxDb4/QrYVpFBAegZze65CvLU87mLi+rJ56QCEiOdqmKTtOWsVDpL34fYH2QbJjte
         9e6Fj4o+23NmXknpVVkNuBFhxmWCQrhDKJfNSkR7ymkcjfTmHN0ee0zsZ0W85IGhv1Es
         bjaPQq4YkmnZwKZwPwTmLs84wDSlM9xbdrkgu3WgGgmkY/G5klxDtKoEJGLGvcV3drLk
         cyS4/1w+OEyP3J2l+s5Ovd4DatUEFeeYyBqUF99VeiKVRqmdvXAcawouh0G5hBKyyK4v
         noEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311094; x=1797915894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a8QPpsE/AfKaLSCSHsQO2kEkll+LCiXexJ5kykDJL0c=;
        b=ZNqfIzrUnz3J5fTzmQy/hbzXfb24A3jJaCNurK4lug/3EOXdv7Zc4epsoPDRTd+p2H
         1/26fjAunq1tuicgG56BBX3VvwDJv7MRg5JzUt099NZ9yiRtuDQMzMVuMuHH11IMLDAv
         MBBiXNm42aw9QBpklu1hyd/lDMjKn3gMNuddtzd4r7BMrjgMgm5uZUMe4kH5N94lyK0t
         wdbTM54f7jmE0TK1x1vCx679yyWG9oazTjMZi8z1nq7ILmlW4BVFE33fSv3x9DWvMLsG
         FrwMMYAsrlQ0eSJzl7MW2vw8Z8TkrZ9MDbIuavWHisPZa+W7BGvK7qeMfH09f9992jOJ
         R3Sw==
X-Gm-Message-State: AB4q+uE6tDCSDWkpPZy57n8xNwbteNEDAG4NpzDWPuFkwaG5dg0GKu15
	h0qnPqrgdRtLlvbbGRvgbyLzJktpG9zuJ2CiUpsqq6UKOIPb9kf4+VFVvaSefA==
X-Gm-Gg: AZFdTZepZX/yztX3Hbt/E8mjcli5XA+ay9SYXYdFYJwsYkE4+YXl1wCSe7+PcNGRpQA
	+FTdTCzhiX3P8lg0QPdi0HvhYEf2ZXBZcm/8PntOmPO6FjRijruJYDGIG5jt+0TCnPPYNkENFro
	siRHVZEqDukYFEwbycVbkv4m+4CY2dG0/NT3e4Rmb4ByX4AhmxSBK7EjIQf1kxa/683N3jmmpcv
	3vrREezpIfssiowmA/rrKs60WKx+TbonazXaKSqEJQplDy4CZkDcu/KV82g5CFEistsNZNmmwVM
	zokHznSYH3UjEGmUD1pKFDyCg3iULL8ffbNO8w3UuwRPLGQe/n5kOhURNx5YmoSumLtpkLjscqp
	HT9y4w3/RkvLsMls6ufw3+SxN9AGXQYFBu7uAdkh6kyFTe1EskBN5N5AY/j/bPzhSXhyCVqyqMo
	OE/HjEG7GGikagztZo5IhTvBm442XlvEu++4QLNVx7WO+aOrq5MG8ORu1VNfaZOiRtDvmKfVBC2
	CdwiqgKu081mmJ0va1zTCIObvSdC1jv8CT+4Kau9LoNEZunJK3L++oBdnLujhNns8UW5B3JOFU1
	+zgan4jcDnQ4HJ73DfRuRq6Wo2LkSYumX3MXdRAwkTcloA==
X-Received: by 2002:a17:902:d542:b0:2ed:2b2f:8632 with SMTP id d9443c01a7336-2f4a92b56a4mr72319435ad.22.1797311094009;
        Mon, 14 Dec 2026 21:04:54 -0800 (PST)
Received: from localhost.localdomain ([167.205.22.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563b0sm5509115ad.29.2026.12.14.21.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:04:53 -0800 (PST)
From: Ahmad Wicaksono <supersonix03@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ihor.solodrai@linux.dev,
	ast@kernel.org,
	daniel@iogearbox.net,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	shuah@kernel.org,
	broonie@kernel.org,
	linux-kselftest@vger.kernel.org,
	caomingpei@gmail.com,
	alan.maguire@oracle.com,
	paul.houssel@orange.com,
	Ahmad Wicaksono <supersonix03@gmail.com>
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test BTF dedup of a recursive typedef
Date: Tue, 15 Dec 2026 12:02:55 +0700
Message-ID: <20261215050257.8235-3-supersonix03@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215050257.8235-1-supersonix03@gmail.com>
References: <20261215050257.8235-1-supersonix03@gmail.com>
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

Add a dedup_typedef_cycle subtest to btf_dedup_split. It uses Go-style
"type P *P" (typedef P -> PTR -> P) in a shape where dedup compares two
copies of P with btf_dedup_identical_types(), and checks the deduped
result.

Without the previous patch btf__dedup() does not return on this input.

Signed-off-by: Ahmad Wicaksono <supersonix03@gmail.com>
---
 .../selftests/bpf/prog_tests/btf_dedup_split.c     | 55 ++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c b/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
index 5c15a6b7f4..c183ff3752 100644
--- a/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
+++ b/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
@@ -668,6 +668,59 @@ static void test_split_loc(void)
 	btf__free(btf1);
 }
 
+/*
+ * Go can form a type cycle through a typedef, e.g. "type P *P". Struct [5]
+ * is checked against struct [4] before the copies of P are deduped: member
+ * 'a' records [6] as the hypothetical equivalent of [2], so member 'b'
+ * compares [6] with [8] structurally, following P -> PTR -> P.
+ */
+static void test_dedup_typedef_cycle(void)
+{
+	struct btf *btf;
+	int err;
+
+	btf = btf__new_empty();
+	if (!ASSERT_OK_PTR(btf, "empty_btf"))
+		return;
+
+	btf__add_int(btf, "int", 4, BTF_INT_SIGNED);	/* [1] int */
+	btf__add_typedef(btf, "P", 3);			/* [2] typedef P */
+	btf__add_ptr(btf, 2);				/* [3] ptr to P */
+	btf__add_struct(btf, "s", 16);			/* [4] struct s */
+	btf__add_field(btf, "a", 2, 0, 0);
+	btf__add_field(btf, "b", 2, 64, 0);
+	btf__add_struct(btf, "s", 16);			/* [5] struct s */
+	btf__add_field(btf, "a", 6, 0, 0);
+	btf__add_field(btf, "b", 8, 64, 0);
+	btf__add_typedef(btf, "P", 7);			/* [6] typedef P */
+	btf__add_ptr(btf, 6);				/* [7] ptr to P */
+	btf__add_typedef(btf, "P", 9);			/* [8] typedef P */
+	btf__add_ptr(btf, 8);				/* [9] ptr to P */
+
+	err = btf__dedup(btf, NULL);
+	if (!ASSERT_OK(err, "btf_dedup"))
+		goto cleanup;
+
+	/*
+	 * The two structs are kept apart because the structural comparison
+	 * gives up at its depth limit, but all copies of P are merged.
+	 */
+	VALIDATE_RAW_BTF(
+			btf,
+			"[1] INT 'int' size=4 bits_offset=0 nr_bits=32 encoding=SIGNED",
+			"[2] TYPEDEF 'P' type_id=3",
+			"[3] PTR '(anon)' type_id=2",
+			"[4] STRUCT 's' size=16 vlen=2\n"
+			"\t'a' type_id=2 bits_offset=0\n"
+			"\t'b' type_id=2 bits_offset=64",
+			"[5] STRUCT 's' size=16 vlen=2\n"
+			"\t'a' type_id=2 bits_offset=0\n"
+			"\t'b' type_id=2 bits_offset=64");
+
+cleanup:
+	btf__free(btf);
+}
+
 void test_btf_dedup_split()
 {
 	if (test__start_subtest("split_simple"))
@@ -682,4 +735,6 @@ void test_btf_dedup_split()
 		test_split_module();
 	if (test__start_subtest("split_loc"))
 		test_split_loc();
+	if (test__start_subtest("dedup_typedef_cycle"))
+		test_dedup_typedef_cycle();
 }
-- 
2.43.0

