Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115521;
	b=qnnKxq7kQ3Q/vKFhKmSdQvMBypDgBMuNsG6yAJzkw4r9rkk/VyTf01uHeeznpTbB0ixb
	 xq6sdsO8FhBWWTGmKz9wI/G09FGIgZOOLTXPylpnJrLcn6BcDoOYXjvpmDFquD2fEFCT1
	 EyS2n6J26DA7Jv57Rk+wSRgMYB+0h95uP4fzIdwUpkXBY/dxEVSvjt3yUCxNLmbiklsq4
	 D6NHayW8xV7bDQRby9vJdAAwpAZW2qiGbW8wOc0Xy8ul54S+2Gqz7M0AgV/ZjY2PlgdsG
	 mwtk5g+qD3kfS/DjSw/CO4H9mbKGe0HoQoigZTsQuXGR6YRW1j+v5Mm9Vd7jbodI30A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=stRwVaWagSWNAHvbuT2DIB9ZnwxObcx+oNd80dLg8no=;
	b=4Emeqb0XJAyO5IR9Ht08oj5tJbNBa1rh4JU4zuxz/1D/OvSSeSLgv1lEp0Pp2GEfqM3o
	 YpQgJoWtsys6jjFl200QQ14uVehY/8WL2OYsITmtn370hoShxJEU+mAvIij0QoCJc3g+m
	 4pETlKbnHEsjLrErJrs403uJA3Kj7ihohVp43QjASfL7VL2lkTrSB5cOsNcP8iWgCqQlS
	 cJdkyZZ2TLMoDxVfUVda8vyzNKvb7xqF11QvPv0lot+a1STCqXdelevg3eZlSD/ZiZ6CL
	 Q6eYn9XK0a59Xmm2X43tyfvDQecpxk93a+rjos443NeY76VTEsqLBS259cyezjuStMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCEdRfjK;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C5D606A31A
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 12:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCEdRfjK
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1415688b3a.3
        for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 04:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798115520; x=1798720320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=stRwVaWagSWNAHvbuT2DIB9ZnwxObcx+oNd80dLg8no=;
        b=kCEdRfjKMf2WMslO78+PcyIWBdFZv2Zvs51ukLBL2VJ88Cqme0Rx9A+58gdQ8gzqAO
         roONss+VopDPKJgWPOKub1XCUFSx2+A6ISQPqiH/GDKC7/t+l4bPyW/WPLwbdSF8dLZJ
         Ngqsmbl2LqbMTcYYOGXOBE4lGS9w46YgL81815fGxOyDbgogid2V0OH+e5icdYMQcO2k
         Mz33j54PR1vwRC6cjsNK6MOeyozvKgpU2oTHINN+eSvuSARQlJcX8ta5G7IgkoYHfkFN
         ccVAt3X6HFOd1HeObfUyxd+q6U7VXvMKrTP3Lt0LdGV04sHglk4cXIjYO55RLTT+CP6r
         /ROw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115520; x=1798720320;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=stRwVaWagSWNAHvbuT2DIB9ZnwxObcx+oNd80dLg8no=;
        b=Tr9TeXcHhzBhhMZJxWAYArN+navi+Ff0jZBXknLtMskZdwc/SmsOmIcpL41t7Q0UbQ
         xHfWo3sqwakQMSU1pEg2NpQh1Sf5lmXqAShaZuIBYMKMWruj/ZUlfB1Hn1rSiLgnJBgH
         PZ6LWncBFQwhSHUrdmjxJl+yLcyDSqsBWSNIIoJ3HU75+a7E/xdGOguecF6Gw1SrE84X
         qAoZLP4e5HNCKIi1Ot6PBY2Qj/+N2ksOKoSjrP0ajVaPWElQ/5WQvRxhJFYL/OwWby3V
         YRD9QQBP42d3fpk4QI3he8qiVA0DK7m+gaP8r/tyRHwByLrm6q+2P/OGeCE9kVK7dJbN
         b4mA==
X-Forwarded-Encrypted: i=1; AL+hErFtVT9Y+/+t72486yGVxPy1wqe5CB//+wQBByMO1y5weI276j1qrlXpQrD89vFjndnE+Qg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCu6HmraM1D6cpXSTg/nXnqjkSCBcOm9ENmif7oicXxMSckddh
	CcgJoRQghkIJ2Er/j9FsHddE+VIu6axzP55foMBuD5UxrvAZ++gXUfJs
X-Gm-Gg: AZFdTZf6nCtoxfJArHpvuXCw58+kJz15fWp7F6177CZrsetZ5jMEMzw9oiZ3KgpvNPQ
	uBJLo6p6oboqz+nUqJHm6fEHuKymr1NUcMJcpTbo52OYWTr3MOxpL6Yn0D/N7KsugMV7zdQO7G+
	dm6pwkM4ZPqhUJrBP4TJYl3Ru/Lcqd9z5w5ZjQGTBQxXVhH0xWvwT4y74KR6QjJsU3MNUgm0EcW
	XFdC4TE+97sZKQ6bCAvusj37lxjzwvZVJs3IPZeoNbPrQhQ9Gn3nnJgCchnfPUN81v8pNb+GoHu
	zpghKnMQsEz/PyQVlBR2E2+7pyYKumHHqpkz9gxM8Fpbu1ZeLeDxqUIVSCD1VcQ7LIDrYBNTCRC
	8iQN0KezFCXfo65EmvIzZccc3xL1MSVJm/BXakbPtoH/SJQ/8t1fQ9blw9lZxdjssc0cVUN90kG
	yb2FKgliyLY2GGqu5FJPteUkzjXL+WEo7X9FhCV228jixQNnVDCiMhPfUmezhvkUXdE9zVDpum2
	DL1ed+b2ueTWhZkIG8m/Wxk73HX+fKmYVFvo1Q+a+8gglTMpH3ewr2zGhS4hdGhtpcwVITDIzpQ
	oG9xoemGIwYHT90K1Bvk0+9gbVez++1B6z8vuASbQeUTfA==
X-Received: by 2002:a17:90b:2fc6:b0:3b1:bee2:223d with SMTP id 98e67ed59e1d1-3bbbb7bd990mr7277779a91.53.1798115519889;
        Thu, 24 Dec 2026 04:31:59 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm13303885b3a.44.2026.12.24.04.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:31:59 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf] bpf: struct_ops: return -EINVAL for a non-zero module member
Date: Thu, 24 Dec 2026 19:31:52 +0700
Message-Id: <20261224123152.1241512-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

__bpf_struct_ops_map_update_elem() requires the "struct module *" member
of the user-supplied value to be zero and fills it with BPF_MODULE_OWNER
itself. When that member is non-zero, it jumps to reset_unlock without
setting err. At that point err still holds 0 from check_zero_holes() or
a positive value from an earlier st_ops->init_member() call, so the
function resets the map back to BPF_STRUCT_OPS_STATE_INIT but returns a
non-negative value to the caller.

Set err to -EINVAL before jumping to reset_unlock, matching the other
validation checks in the loop.

Fixes: 85d33df357b6 ("bpf: Introduce BPF_MAP_TYPE_STRUCT_OPS")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 kernel/bpf/bpf_struct_ops.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/bpf_struct_ops.c b/kernel/bpf/bpf_struct_ops.c
index fa97cadb1d0a..f7db6826047b 100644
--- a/kernel/bpf/bpf_struct_ops.c
+++ b/kernel/bpf/bpf_struct_ops.c
@@ -1011,8 +1011,10 @@ static long __bpf_struct_ops_map_update_elem(struct bpf_map *map, void *key,
 		mname = btf_name_by_offset(st_map->btf, member->name_off);
 		ptype = btf_type_resolve_ptr(st_map->btf, member->type, NULL);
 		if (ptype == module_type) {
-			if (*(void **)(udata + moff))
+			if (*(void **)(udata + moff)) {
+				err = -EINVAL;
 				goto reset_unlock;
+			}
 			*(void **)(kdata + moff) = BPF_MODULE_OWNER;
 			continue;
 		}
-- 
2.25.1

