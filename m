Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895704;
	b=kKt+ndCjpUEKIadarJivl9H3Em11PC6/9dRBoo9fd232qXZKRV1lCw25XwpO87LZfRfC
	 s9b015HhQ3zfoLhQJM8x517r4VMjvExSUfR70E8Gt4Th0D7HG6LJE5VCWT3bwdSeqTRgO
	 nfXsq/g4uY8851BEzrKKj3/uidoBZvGOd2g4kyrDVdD8LNeqnccxko38oM1+meA6L+GiK
	 8hQNP1o8uL10g7Jmvz8/LXuNpZfEo9oaX9+yr/GYyXq7oc5NHaNhfH/7OARJDkYQMCXSF
	 18YqImRpg7DJjNOHN4Ph0qh55Ki8/m02qx+5HYTkjTMlUYaFKIITRW1CYrY2jqRyurA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VHu8TjhdIRv1NgrRDcN2FUcDUSktuu3ISJxpjzO6GEI=;
	b=fxpZx4OtQ3kKcTrCScB97B31Uq/zXqwPyiAaWSuaue5QcRZK1fHZASl4dIX+eg9AnK78
	 H3AQIdljUAO7j3c34sSdVoI5ZZPL20Ej5KGd4mhZETPKSRzWW041pWZ7+gBC5E9Utu7zY
	 czJNoQsfFw7E4xjhE/zCT0mt+FVILdFHhuWZ9BpoyfWFqKBJsKdw2HAeAHd+jttD8hB8F
	 O3iMoyvT5dzCKIrOD6iw2zqEf1b2TPX4BvrKlo8xOLpZJzOSHD4NrbT8RgIzj2J1FzEIy
	 DoPd7ffqNCRqLMdBAjAvsTQ1Iv3/kpeW03N20Igenpm2IKchUU20/qdjexjfB8qmcEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVAOsy46;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2F8606A683
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 23:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E2F8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVAOsy46
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f24950ad78so118327b3a.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 15:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895703; x=1798500503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VHu8TjhdIRv1NgrRDcN2FUcDUSktuu3ISJxpjzO6GEI=;
        b=kVAOsy46jAQyxJNAs62Oh6gSBLWwTl0ou0IIA9k2Au//W4C6bioSfAwzOz+UtJ2I+E
         RXVHxYbl3FagRHlt0XLnsSPf9aJDChbghDrfEe3V609gcjy+Fvf9mqhzfSKYeXFFEf2s
         GbZFBmTR5iuvvh7aDm3X29hL8RYostN9bXX6QKacchE+6+hPkMSYkpGcm0O+eIKyivB5
         in53cBjNt+Jtp8mjpevjBGT9L7Wra3hhCDO4aVjdn8nerT/2PjmLO8xWLjxEa0mJJgnT
         RrbBcNxtatVEZyLA+5YIodK3xN2syPdcF4FkgyiYhx2XLzwWWjX3OuFi0wZj6Eqxlxcz
         tUeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895703; x=1798500503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VHu8TjhdIRv1NgrRDcN2FUcDUSktuu3ISJxpjzO6GEI=;
        b=ds3DBtB4NxbCsOjqrk20QDOB3MqNTjonHVLmkcwwJMo8qEAq5gqBo05D7YLaosyDzv
         GUB2OHDgZmZ+BlObItYKS0Fy4ZpCCo848ObBvzdU7PemWo+nmBOZCP3CZAVbK8xXRNiw
         +rWbitG6Jdsz36en2EHi3PSa+00wn9tja81zI7avb0FzDJkqriEK48b6nQCvcRMarM6r
         eLtdsi4gBNOgo05iHJvH34BPenx66NROw/PYOd57O8JTE4sMVnzD9wfSEL1gF4Kvc7tD
         niw0T4Ld+jGVGW52E5Oc30B1zvIDxyNfCvUhHgw3yjI8b2zzJHCbRJEAnx3Tv06Ej8rj
         YO4w==
X-Gm-Message-State: AB4q+uGr9wk3Rp0oWqj4j/1TPDXW80vY1o+zU6IkvrzQTrcvaU/pK5za
	40S0qiQVKzN4pv6hvF98fyAOONCgw1tCIogIcs/P9d9kEH5CuH738W5GxxmxEVOd
X-Gm-Gg: AZFdTZcW8wtMC2qBGokyn4RnXS7WBYFiwZZhGHQPNP8xQlEiKAEfWxW9+GC/zoMJIkk
	KfrJkqSVJMgVCtz25ElbBi2itgmARUImEVtFFEv0rVC3O9f5NhxP+2yaRzvqsNWoUdCCKuJLfJf
	lXGVJRmx8zaX1znKAuVngLQ8mKSixIOusJEfmVLkqDWB/S5Do9cVfc87RfRBnsV75z8Hp3JbpUB
	+YP8ksayRY0IaDmUhesV6p6W/EOsCeAbv9+v32O7NsMvtAudgZrPkCdFDIIey8F0U1erq4iYeRY
	WVTsHW2eZQMKg9u24zDIgx/ApUX4i3781UwYd6cm4i9JqDaYfc//L8XgsemqS4tU/b0BwZZdCXT
	eF772/KpHGkeo5B9GdGDzi3W8+2jYuAXJSf22O/hmF7SfxCrYYv6GQ6Ml8YRcTzf6faLlJufYpF
	49XmFqQ434ZvbEv7PBmGGrtlv7QvWMgiZDhT1+9SoWkVkcmYU/7sInuRFkLKhwpdgPIQTqtDYOH
	0bt4ZsF91U8lGji6H7sIpCqZAoHeERWFFOg3MqQoPcFUY6CrnjZa+surAOSNKr6nNvZLighepul
	Hnad8pJS4X+eg3MdAHZ9wXveoNlEAD/w/J5J/yCTmolx8iwxqpSFaH62A7uoWaAIV3xNggNMeXT
	bEl0E38iUmKB6YiteMkP0yad6dIqaIzL3iWgT8G1YUKuD6hP7PNCMN+oBlg==
X-Received: by 2002:a05:6a00:1704:b0:8e9:3cca:a40e with SMTP id d2e1a72fcca58-8f274dfbad9mr156113b3a.48.1797895703437;
        Mon, 21 Dec 2026 15:28:23 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm6657177b3a.38.2026.12.21.15.28.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:28:23 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test a bound that reaches a number through a compare
Date: Mon, 21 Dec 2026 15:28:06 -0800
Message-ID: <20261221232806.4149866-3-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221232806.4149866-1-priya13swarn@gmail.com>
References: <20261221232806.4149866-1-priya13swarn@gmail.com>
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

Four tests where an index is compared with a second number, which is
bounded only after the compare: an unsigned, a 32-bit, a signed and an
equality compare. Each is accepted for a stack buffer of 8 bytes and
rejected for 7. A fifth test compares only the low 32 bits of the index,
whose high bits stay unknown, and is rejected.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 .../selftests/bpf/progs/verifier_equations.c  | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_equations.c b/tools/testing/selftests/bpf/progs/verifier_equations.c
index 21a30e6c9b3..8384becd5a8 100644
--- a/tools/testing/selftests/bpf/progs/verifier_equations.c
+++ b/tools/testing/selftests/bpf/progs/verifier_equations.c
@@ -1585,4 +1585,45 @@ __naked void rest_of_packet_bad(void)
 	: __clobber_all);
 }
 
+/*
+ * A jump that compares two numbers relates them, so that a bound found later for one of them
+ * reaches the other: r7 < r6 and r6 <= 8, so r7 < 8. r7 is tested first.
+ */
+INDEX_TEST(compare_then_bound, 8, 7,
+	"r6 >>= 1;"
+	"call %[bpf_ktime_get_ns];"
+	"r7 = r0; r7 >>= 1;"
+	"if r7 >= r6 goto 9f;"
+	"if r6 > 8 goto 9f;")
+
+INDEX_TEST(compare_then_bound_32, 8, 7,
+	"w6 = w6;"
+	"call %[bpf_ktime_get_ns];"
+	"w7 = w0;"
+	"if w7 >= w6 goto 9f;"
+	"if w6 > 8 goto 9f;")
+
+INDEX_TEST(compare_then_bound_signed, 8, 7,
+	"r6 s>>= 1;"
+	"call %[bpf_ktime_get_ns];"
+	"r7 = r0; r7 s>>= 1;"
+	"if r7 s>= r6 goto 9f;"
+	"if r6 s> 8 goto 9f;"
+	"if r7 s< 0 goto 9f;")
+
+/* r7 == r6 and r6 <= 7, so r7 <= 7 */
+INDEX_TEST(equal_then_bound, 8, 7,
+	"call %[bpf_ktime_get_ns];"
+	"r7 = r0;"
+	"if r7 != r6 goto 9f;"
+	"if r6 > 7 goto 9f;")
+
+/* The jump compares the low 32 bits only. The high bits of r7 are not known. */
+ONE_TEST(compare_low_half_then_bound_bad,
+	 __failure __msg("math between fp pointer"), 8,
+	"call %[bpf_ktime_get_ns];"
+	"r7 = r0;"
+	"if w7 >= w6 goto 9f;"
+	"if r6 > 8 goto 9f;")
+
 char _license[] SEC("license") = "GPL";
-- 
2.53.0

