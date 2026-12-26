Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291318;
	b=c1QTJP3ii1T/RDcHNewIdA6YfxgJbJPDB1WL5nE1Zg1/Lhak8SgNLkaLO42g2UIsFpIA
	 j8jVQ+w/LedrXpniKzTglR8LtiEQcDMHARm/25fvN6SXHyB3rdcoHOHFfFZkrRHHpnmUt
	 +3DCpN4pBICcqMNixxU/vgHP6JSzme7njsrKXB/BgL+PLc/87Jbb8SKsGsQYMHUFUK7dR
	 kX1V0lGX/V+eNj292CMLOW0tHrCtl50IpO4HI2EN3/mXz51yi6acakuQ99+ngOburd0w4
	 UIWrgRHwNGk9L0Ll5a7RJ9bUxqVHnebvxHYD8jAhw6Ojppv0pAiD1ZXYDwKHI8NK+Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KJTPWMjA+i8AnfUmnrgT97qYw05p0dKfj9eh7q58DxE=;
	b=IaTMwwcDtWdTtYbMiIdbO41maL8Oz82zy1X5W25+DeBqCydXzhj3YWShk7e3lx2LoQXp
	 vLNRqoJx44lbyjkTkGfSx4e/s+2Y8OCrSR8Mh4QGFcz0sjfUKKky3AzhKLSMgc94NK5Nw
	 re+LieeS1TUIo5iqS7dj0963ztXqBNScBof3AmFy6dbpms0PXcRdZfWrs43VOTakzZ0cW
	 Jilj8D+duryLhHvKpMF86JnN55m8VStYL3meaqqLF7HCRcWqIXy9db1JfEDAwZfcAMq8P
	 SiQAO+JOOJP+FB9Yh2iBZubta2OtBq9B41qAAsSAG8VyF0yUA1LNqJsxIVYqGPsYuVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=FSw29eEl;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483A3606A31F
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=FSw29eEl
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so29264315e9.2
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798291316; x=1798896116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJTPWMjA+i8AnfUmnrgT97qYw05p0dKfj9eh7q58DxE=;
        b=FSw29eElwdB5jZfxOqhKpqSqwCbc9huqMBxge71hTl3DFODaNcQJ0lqWnN5JWTV78g
         Tny6oj5LGCVTNi6/TTu8J9oQzHwB8+88G+w+0AK2IEuQeaLcXNJ4r4pJOHLTusU6fVxS
         BWct5c+rHTf0fyga3hXCss5MjwtLoU15zwl3QfX1K36Tzo5H5yR6qD/LBpecmungz/vl
         92ZLnFWuOtC9hV9Fn9XCa/ARZbPZKqp45BEKcCdchEH3J/ZlmM3m/07ZSh2MefsvhlFg
         nh8w3Mpp+2hPqcBIJvV2p3xqk8Z3guhFhCzs7J6EJAUdzJSNNNNvQgvbZtCDZoLSydzO
         JefA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291316; x=1798896116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJTPWMjA+i8AnfUmnrgT97qYw05p0dKfj9eh7q58DxE=;
        b=FeIsYj/1AqUOqxeZ/em+ldbmQgQs3u8hmRKypmQeM3Vm6nTh2h/gp0bK7faXrBrLPv
         EvBmLvQ3IvC1i2nhAZCZWfW3WYSZitL3p4MVBPAtpbjp4wl/4VUt0vQn8m0zFEWXTC9O
         yU+Le55/bYh0HLaEvIdxRqUBZIBzvIhSrLQeWZ1ezgDf2xiAYMUpyIZsEjZ8gZxKDFFY
         or/zxpEj9Yysu4mf6qo6HBQkL8GZ+7+thfstpBPWaNSJWlZBhAA46O6I/WJ4FxtsOQby
         p87vDDch/prfwak9hbofG0aUkLEdocrj+0msx8BoKxfcz8vqgQtdErG/XeaVYl5XBJw7
         sE9g==
X-Gm-Message-State: AB4q+uHx5hkUyNUZd1azH8uRZUhH7mizZc8jg8+w7lDYuLRvQbwhZmUE
	QrvHPwtW/QB5OSgr/Wj6StOhlSYo0JKI9vA2RjveXrJLqewz6LayENcD1vpfsx0uhuyo/NCMaU6
	rQW2aFZAK7iY=
X-Gm-Gg: AZFdTZfjZzcf5Zz8NPGhXfbLwtX+qe9dE2YCwFwSWT+ZR8eILj4WjfXmZ6LDOsb41kL
	Dkq77jaNodlThohzT1kt1yZRsNYI2KcspVoAMaLiTIf9Fk6eRfZqK3l8zzAUCmOlFRC3sXjQtGm
	GAExvk+/d4HHRY4pkuEzAmi2N/B7q+YLT22HsbYsfC+HOJilhyQfgzvLL3i+qzsSCBh8pSUr4P0
	ARqLj/hsQuKxUFVfvJGqxWfD3Arjlv0CV4EkqLPlyTCjU13YLQ/jtJvox/mSyrI5Smk02fFZPeG
	nLzBDVelzvG+lHSvOrEJHzSCFPH6Dxb2/G4R9OxySzOiviaVA7aPKRyTrc6OAsYMkQUxU1SBadE
	4eQT47JmDUN/gVuFLPZqVygaQg/g2mzXrahUheszxKbnC3hi+Dk4fAJ7LVeSnRq+sIu4c7Iqyub
	V18tn53lx6ixJGnF+YFpLYlFwSvdi6g22vPb2y0ZYH11JSb+cDWH16nGZzW2Bl04/dJVGKOI8/L
	L1RSsOWxJ/Mp8r1hUShM9+DeYwv84RS+odVv/3tNv0hzl8/WWDAvHlxztUmwtr+cmuMPwa4L48W
	GuIHSMqElYhgD10bSYXrZ5oSuHNUQZhpBruiIJX1xt3+/yFiqGho+sRomVqP3X9betTZ8wCa4ls
	OpQ2j8rnjGTQrXwW/WrKy+KWiz/4Nce0MKMQRnim7nt/BFyIKtGz7DPNVnMCUmX/e/u79ZY6LFD
	A06IPPtyM5nOS9dwTaPYumzvoqWnD2VZUeoPwWxo9wzfOI2mXYdxopguhF8eMqC8jmBPqAbhdy/
	UyKjRPpyWCl5RjOYEE6PWY3j27zy8iLnCu6UXb615p8d3az
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr230687975e9.11.1798291315739;
        Sat, 26 Dec 2026 05:21:55 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm399397625e9.4.2026.12.26.05.21.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:21:54 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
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
	Sebastian Drazsky <sebastian@sebastiandrazsky.com>,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf-next v2 10/15] bpf: Keep the length of a packet between 0 and 2^29 - 1 bytes
Date: Sat, 26 Dec 2026 14:21:21 +0100
Message-ID: <20261226132126.95296-11-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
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

The verifier will rely on 0 <= data_end - data <= MAX_PKT_LEN = 2^29 - 1
for all programs. Two places do not keep to it.

__skb_flow_dissect() subtracts the tag of a DSA switch from the length of
the linear part, if the device is the conduit of the switch. The linear
part can be shorter than the tag. With 14 linear bytes before
eth_type_trans() and an EDSA tag, a flow dissector program gets
data_end = data - 8. That is harmless today, because each check against
data_end fails then. But a negative length is a large number for
"if (i < data_end - data)". Give the program an empty packet. hlen itself
does not change, __skb_header_pointer() can handle a negative one.

bpf_msg_pull_data() and bpf_msg_push_data() copy data into one page
allocation. With 64k pages alloc_pages() can return 2^29 bytes, and the
data can fill all of them. Refuse this one size with -EINVAL. Kernels with
smaller pages cannot allocate that much at once. All other packets have
other data or room in their allocation, so they stay below it.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 include/linux/bpf_verifier.h | 8 ++++++++
 net/core/filter.c            | 6 ++++--
 net/core/flow_dissector.c    | 3 ++-
 3 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 340da56f4b..3da8b7eebe 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -3195,6 +3195,14 @@ static inline bool bpf_is_mem_insn(struct bpf_insn *insn)
 }
 
 #define MAX_PACKET_OFF 0xffff
+
+/*
+ * Who sets data and data_end for a program has to keep 0 <= data_end - data <= MAX_PKT_LEN.
+ * A packet is in one allocation of at most KMALLOC_MAX_SIZE bytes, with other data or room behind
+ * it. The buffer of a sockopt program and an XSk frame have at most one page.
+ */
+#define MAX_PKT_LEN	(BPF_MAX_VAR_OFF - 1)
+
 #define CALLER_SAVED_REGS 6
 
 enum bpf_reg_arg_type {
diff --git a/net/core/filter.c b/net/core/filter.c
index a89c777a3d..88daf28e23 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2776,7 +2776,8 @@ BPF_CALL_4(bpf_msg_pull_data, struct sk_msg *, msg, u32, start,
 	} while (i != msg->sg.end);
 	last_sge = i;
 
-	if (unlikely(bytes_sg_total > copy))
+	/* the verifier relies on the limit */
+	if (unlikely(bytes_sg_total > copy || copy > MAX_PKT_LEN))
 		return -EINVAL;
 
 	page = alloc_pages(__GFP_NOWARN | GFP_ATOMIC | __GFP_COMP,
@@ -2908,7 +2909,8 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	if (!space || (space == 1 && start != offset && start < offset + l))
 		copy = msg->sg.data[i].length;
 
-	if (unlikely(copy + len < copy))
+	/* the verifier relies on the limit */
+	if (unlikely(copy + len < copy || copy + len > MAX_PKT_LEN))
 		return -EINVAL;
 
 	page = alloc_pages(__GFP_NOWARN | GFP_ATOMIC | __GFP_COMP | __GFP_ZERO,
diff --git a/net/core/flow_dissector.c b/net/core/flow_dissector.c
index 1be6c739e3..51c398ab51 100644
--- a/net/core/flow_dissector.c
+++ b/net/core/flow_dissector.c
@@ -1145,7 +1145,8 @@ bool __skb_flow_dissect(const struct net *net,
 			struct bpf_flow_dissector ctx = {
 				.flow_keys = &flow_keys,
 				.data = data,
-				.data_end = data + hlen,
+				/* a DSA tag can be longer than the linear part */
+				.data_end = data + max(hlen, 0),
 			};
 			__be16 n_proto = proto;
 			struct bpf_prog *prog;
