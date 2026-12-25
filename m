Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204225;
	b=VuOWZqM17Eyd3XU+Hfw4cHRqzZtX9JLalrc91zeVFX167C6yHlXEvvwgnuXfnaLwvLd6
	 Vggm9rGTsJxtH4t371N0aOEyjOin2Cxr8pEQY6i1jCzMBdqYGgYbL8AXQcyC4UyWwpVjs
	 +k1wAsi8weTV2KCKr2VfG7vS9CZzVX/6K+9ikbfZc0kFUurH+5mZbMqTvqzJA5BgjTOAg
	 ql7+noXSeuNcjlSFI2suL9ewTHfhHbyNPXidUxKZpHFT9TIe7TCQzv+wOyKCcyk9CtI0R
	 3Sd/1qqGP/smNnW48hUv4wEuiv6ajcKJsiUoaK111TZ1mpcgGIlS94Ar6nBGS/iGVhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qaCRxksD2rnYUaCJqjm4DiQ3zdh3QKnCpS1d760IegA=;
	b=r6/TdLPIC/NCC8JhpguGTQkWp8wyPJkT0TrBtdwag2UbelMAN0c/gQZuEbO5dzKP3SRg
	 E7n4e1usXzYpYfKEYsSnzM1iMyYuS9mRz9/WU+1ABII9YBERqjH7EXtVTgHUcBZadWnej
	 cCvRvNkSqqTXifTz146JzmIWaSW0rpBezr0MTa85nOn5cgUWxjSl5doADc5vbx6gH8ojg
	 cIJe+IUhDzo6H2zkEjHcDVcb+zuEGMwwi9BZXRGcm1qeZBOL7FFTjA1N0NPzmL1GTOF8Z
	 qmWG+lUe+94EcQXUKEKJh7LvDJsahXvx81zfEo7rHhXoUyAr9Mi+IK7BqObff2vlEZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=RHKlLgjS;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8DE606A31F
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=RHKlLgjS
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef23c94113so2417622f8f.1
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 05:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798204223; x=1798809023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qaCRxksD2rnYUaCJqjm4DiQ3zdh3QKnCpS1d760IegA=;
        b=RHKlLgjSLvFPXzOYRjP+zkDPrvDfoRr2zTVHdfMr/krF6HQCqy8CsAVZ8WWBygblLt
         FW4yeCKpHOqOOZ0llgRmfBBtUI2PPakI9Z0iWrpjW67bCHrbTBuDSVs2uB9K9+vG+SuB
         3wXjKAx4Y7njADcGk+3hCUH4PSd82QLK8MELu8uTEzueY4MIzKTw72ApXbI7ZWIjfLaT
         thnxtVgGYqX0Fc21Fa5D/KZ8K/GReLunpSVqAloSLgR8gsylZEh5XqcZmAPSUh5KU9JQ
         K7iirJyhm4c68lEFChGKV5SJWJecmiNSwvfPwQQUMKjc0iEZJVTUtxR9ACjNn7DC7CZm
         HNgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204223; x=1798809023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qaCRxksD2rnYUaCJqjm4DiQ3zdh3QKnCpS1d760IegA=;
        b=VQNuFxiZz3fCkN5kSR1gqmfydLrb77A7cT+u1x0I9RV4Uz8CfJT9fFCocT679PAqrm
         e7L0Un3MklZn3gPqjM1fOLDNJkbHf5a7EG3FfE/qFQr9gDTIIZGfXNp/d1infTf0Bcd3
         nX2GgMxpKbH2vIQWzaBc8cRTREk46f2YcNuAqHS1nLEyLc9P3nFp99wYEZcBmRx8Ssp9
         Y3HQM4XdnxUGqhIDm+dIF+uZD9tSUIj4rsGtM/KBCcPmhUPiMNbBT6Ycu9/I/h7tsKh6
         HHXC/fFGcxiRXXxjTaK6VrRa8Hvko9bEkPERpFgt+xZ29yRF2gOQiF05wYCthZ3trPRz
         VuAA==
X-Gm-Message-State: AB4q+uGtvMcrO5WUx0og++0tyVcvHxrrFvd4fSbAXBJ72b+R0EG47qd7
	aYvjAepa0S0z0eB+myPzFnh/PAF7Bcm2934CO2ZinZyx9wxdndi+7U19IdD5ph7ekod6+BZ0ZBo
	tPNGxrkycAAk=
X-Gm-Gg: AZFdTZcQPWlYV567Fv+zh8q1EQEylu+aV9oQAlUqPBw4crx4pwBwOT26M7uErG1FZNp
	kRQAi2zi68F7lBhkBoxc8lRPv1chlobnBFVXerGRuzuK57bN0JfvZCmJDDkmYthUaNqfAZE/UfT
	uHhSPQYWrVpH1FAYEH///i711AxDCqZWNJ3HsyHwGhz4kNZK1Btgk0ZdfjEbFmdd6HBkBA/Ulyf
	CE+Ly1QQZT5UKBr0ROh0Ol3t9ufl9lBGkZS8+rpYj15faDsvFybrIEjUSW6uVFFKuh7zXFh8CzW
	FGpjRcWvIgX1cDpYCC6sNzuZkrOht3SAwWHUpnGDylqmflcg/d9hhAi5K7tTzok2MWp1K4TgdrP
	cKUnG4bpM5hQI5R97BcdTdQrH5z4AF0jyCFHN5EwOWI+a5XUBn9Kfxm0Jesl/3TCdQXpH/dS7v2
	IQwYpe55i4Hxzsxa6kYgzZWTnfLUYw40TjMf2ZINwzCYHrrSVPRStdcYP7NuTB9TKwm5BcJdCdg
	QLv4n/4kfWf4J78eddodtxFWZdpLTY2dfCnVnXl6pCjHv8n9QhYf2a0V9zS6b9OtgShqKVo5S9K
	0UDyVSL6k7o3QmlbU49ryqA7n4qz9si0Qm5NqQqucW7+sLmszz4q666C20Q5Ym9V9P5UpdSLg5B
	LvC96toTMAiHJh7xli4VE2NsGGr4hmGrJLf16ma+aCS7y6lH/6kgNSTkLLjmpPQzo6Sk7Rm2fLU
	fdJMhSXvjngbRbChT9BOkmaSVDkZ5Yg/O2lNqYPhtVaiABTz5gU3CReQ6QFrK8Rsw=
X-Received: by 2002:a05:6000:2b94:b0:4f1:4dc2:d25a with SMTP id ffacd0b85a97d-4f14dc2d2e5mr5845599f8f.9.1798204223546;
        Fri, 25 Dec 2026 05:10:23 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm40807007f8f.19.2026.12.25.05.10.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 05:10:23 -0800 (PST)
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
Subject: [PATCH bpf-next 10/15] bpf: Keep the length of a packet between 0 and 2^29 - 1 bytes
Date: Fri, 25 Dec 2026 14:09:44 +0100
Message-ID: <20261225130949.55536-11-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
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
index ef7951ac6c..1bce5a8f4f 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -3193,6 +3193,14 @@ static inline bool bpf_is_mem_insn(struct bpf_insn *insn)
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
