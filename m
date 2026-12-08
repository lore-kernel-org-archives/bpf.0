Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703311;
	b=b8gj7k/Lsf2XCryXU4VfgDldb19NvSqTs6XWU7Ly1E07B54wi7ln/LrKLHs9E38D2qbw
	 jIRiRxUj3+9rkKjm0HDXPHG4LiFjfrxoOa1za+7udZ4WZhie5gVRe6cPd0LroD/2CmKlQ
	 YEQn+R7E2gMM1ffXL0KqLFC9ETBzsasctcIw9qvlGVbWEhfjIh5nv4gX873uPvXBJNWDt
	 3zIbr8EAT8SZAcyvLlsCUaYWSd0vy8i1HzX/wUeYboiw//9zMb9Q6PwKnMPPRXfuiRIG7
	 Hnw1eDjwyXaBYUoYOnyTFfPi0205sa6YBQNJSuDqc9fytZxvmAP+JwA06qxDK+tn0vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=0BiOTbzggNvcKO5HyhBWCygAnn2hnSHJsKQdqOMFYmU=;
	b=F9So3yA6jwYeaK4QkKtmZVU9Ql2IigCO28WxzgQJmMrOG4GgMjTRdRXGVWx0pCDjwLqz
	 IzFXsmg34Q8LkVizhPJhiX9s6aWMoArBxAquiz2MFf3Jx6ESxU3FV4FszUdC2sChbchYT
	 OFJhmTCEOw4snaLAQh8/jAsk+Kp+mT40mywbTPyKYqRXMUvajfrS0TWwLwce/UPdIMWY0
	 hm5qSFPBxIHibzhpXtnThVdbZ9IXoHtkoPb2NyLdyV7Z9Qk6wBJZHvJ1xH0MyYssoT0CP
	 QsiQHn4foCkx7dsEythUOzqs5cK8R0lhDErYB1vFN9dhZQjzbv7yLyyWF2JNIjVZmqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yq9OCqYo;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343CA606A32F
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 04:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 343CA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yq9OCqYo
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so847747b3a.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 20:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703310; x=1797308110; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0BiOTbzggNvcKO5HyhBWCygAnn2hnSHJsKQdqOMFYmU=;
        b=Yq9OCqYoUnrF8hkU96PaV+kvj8bQer6x302ZM8yCQCbo4pw45juM5Pcs6zawaZmwJ+
         8sXSlYMKcS4ZJH1hyUCx1V4ES/KDI16J4UimRqA4myVnuEuRzt9CQJ6KQtIbKY61z8Mr
         sjCeozHjeomt8PLPzVCRNUM0mYd0z/vgLkQIY1BZ7mUAgCmwR7WbrkOH8HLZZBTHoiuO
         kqcXqgI7TDa2UYWb/uZeijAQDRYjhaXyJbQDWdwDIWLCQRS6oFOEhrmZ7DeEs2daj0PM
         7EP4/5DtRt/z2vSWLUXT7I7GrZxVbwR3GLc62Bckz0c3mWSdcP4Lwgy5TpHmGRMPTQEM
         KwBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703310; x=1797308110;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0BiOTbzggNvcKO5HyhBWCygAnn2hnSHJsKQdqOMFYmU=;
        b=guOkgpTmyr1mBbXk9CobJICihmih4VHxyAoQclzGOO7VblZLek9EVT+l/nEvnkt5zg
         IOfzOikCN60sIBVncXWDXrbUZOJWMh2W2HWENcMG8y4vkLecQanOoqXAuF5Img4ebtu/
         +NkdO5pHr5MY1u45zzF6nB7FOiDQeHL+VJCGyIyL+Ei2c2zz9fWg5GuTplBS0z9Z/GUI
         S+PBwUcTRtBWWF8SjH4DbrLTzi+l405R/9PmYQkbnq5DvH/cXocbqhFGHGhsZ9MUnE3E
         0czXKXl5uOhPCB3FyeqgL7M8wE2/lSKJVr9jc7l1eTyiQHqdiZ5rCFdYr0jIRqP07T0B
         PdQA==
X-Forwarded-Encrypted: i=1; AL+hErF/jj23O/igSuQ9O4+1p704e2AE1MA8ARN8l4yTebe7Eznk6eZ3jZYcbpHlIh/vZAGjnpw=@vger.kernel.org
X-Gm-Message-State: APuU4Z86SsBs28Diz0Wc5c/Bu58kPfikX/WBHup8eGm+Mhu915M9ovzq
	l2qh0p4pVnl0uM6Yn3RSzRBUTA291MAJ8o8UQ/lyz3nbRuJDMZvLkdGZ
X-Gm-Gg: AZFdTZfdF/h970nC5X8jJflLlpb9dgT3/L4Dx2+PsdN+YU9cQesMB7icr3vW0N2tEO1
	Mrp8wtyrAh/i5zbBAHMxdDkOjgDqMEEFIKfwvQ2OnKUOVBobvH7zzBCkyvxM3wUlU2NjkJZ1Qg7
	N9MvjCQkbroHBlXg5/NtrlRkZW+cqrDn6H4Pd6eb1wlipTfk5+46goKBR69CmMi5E/mC5D+5BH/
	0ZXNz/XfYqwtjpUxPNt903zdeUjqYFzQUvhigVW0aypsR9RlmO5PU7LmZrrBJSlj50rgTQVzHdV
	RDddwh6swUPByzut2ZCiEsWAUmQS0ifp6HxaGi6lUM07OUjwsQYxaUfBLhP14lAdqX4LN3HS6rN
	ajHhZbWKqv7gDHnY3klHzg2xqjlCD7FIpB8PZSWm9iqBci/BLKx7axscxD354ReLdxBtaEa9Fqx
	7+1anC4xDtQciKpguQjgq+cTbQ/StzsCM3mlxXfN6CIP7rQBP/1f8a55/tQeXrsLQ3JOBVCWPj3
	H2fzuqQndB5wUFYuVpKRx2U+Ke0xYp7zqnunrdGn8zVWmiIjF73PziiAp1j5GDm4QkF2hlR8QSr
	n1HKwvmdeSRF2n3IwCYYdAXkbtrgYEOlpr89hkBzbUL+tKll2+WDbKuSFqqfykULlebWKseaMTj
	+4WK4ugNAeYdAXEo+8TZeU9IbIixp0Ex6iA==
X-Received: by 2002:a05:6a00:448a:b0:89e:261c:448b with SMTP id d2e1a72fcca58-8de2dd0050emr12015384b3a.34.1796703310174;
        Mon, 07 Dec 2026 20:15:10 -0800 (PST)
Received: from localhost ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0858fdea9sm3698789b3a.36.2026.12.07.20.15.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:15:09 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:15:09 +0000
Message-Id: <DNF261KV95UT.1JQRX4DOQOFAX@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Paul Moses" <p@1g4.org>, <bpf@vger.kernel.org>
Cc: <netdev@vger.kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <edumazet@kernel.org>,
 <ncardwell@google.com>
Subject: Re: [PATCH bpf 3/3] bpf: Validate TCP option lengths in
 bpf_tcp_ops_store_hdr_opt()
In-Reply-To: <20261208035253.665405-4-p@1g4.org>
References: <20261208035253.665405-1-p@1g4.org> <20261208035253.665405-4-p@1g4.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 07:53 PM Paul Moses <p@1g4.org> wrote:
> +static int bpf_tcp_ops_append_off(const u8 *hdr, u32 off, u32 end)
> +{
> +	if (off > end)
> +		return -EFAULT;

Patches 1 and 2 are not necessary. Don't trust your LLM so blindly.

instead of all 3:

diff --git a/net/ipv4/bpf_tcp_ops.c b/net/ipv4/bpf_tcp_ops.c
index 432ca07..78f7171 100644
--- a/net/ipv4/bpf_tcp_ops.c
+++ b/net/ipv4/bpf_tcp_ops.c
@@ -120,7 +120,8 @@ BPF_CALL_4(bpf_tcp_ops_store_hdr_opt, void *, ctx, const void *, from,
 	op = skb->data + opt_off;
 	opend = skb->data + tcp_hdrlen(skb);
 	while (op < opend && *op != TCPOPT_NOP) {
-		if (*op == TCPOPT_EOL || op + 1 >= opend || op[1] < 2)
+		if (*op == TCPOPT_EOL || op + 1 >= opend || op[1] < 2 ||
+		    op[1] > opend - op)
 			break;
 		op += op[1];
 	}

pw-bot: cr
