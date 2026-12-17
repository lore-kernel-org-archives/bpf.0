Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543647;
	b=nFsMTvraXjoPoAu3VHFDUG3GZGC2LmdOIegb3xHVAe3wnC9yxtHftH68jMIZBsEDRkX1
	 jxRLt43npQD592eIGvZyT9Cr1vvNOBkH98Nf99xqSwumC59tm+IFnhtKQqmxKNQ8RnKVL
	 X06ph6V/HlOO3WCl0dxL5fMBHC/GLHzuumcmdt23mN1/zjQR4L1h0U7cNBur9Eiq2nKkU
	 EQ0leqD5rYoQIBhGtLXBpskGXR0A+HVTYKIqINoAvJXdCjiukHwepQikzi4Zn5G6wvPZG
	 q1PrUER1qc6rr+NcShKsDtlTLQ9ilvRuP2a1AD3ffKRpjJBi3pvHjkjZmJ6ZShi2nZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543647;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pOKbz1AgSgi5cLPuwDajlCs76uxpBtgcC7x6ga3X3mU=;
	b=v8pFBO4jNjr1In+Th3XfMbrpPI87okQ6QcOMSdrefDd4yVF37FG1/1eMu9cgEmxJFJDv
	 1EcN1AIzK3XZq3nJKVzdK4BcDLzdClGh+uaNu5J/tgwLGeNtVhdN3QsQZGijwMZxN5JQ9
	 W83+K+LU7qhp2gsOBRbCHn8GlcNHXhTrDTbSx5oEuO9N7Rsqpm+Oc7dFRpwxqvp1TcxPo
	 Gp+8mswCAod9GcwzOgsE7tr0H4uqBSmgkp7eUPu+gLV8E7HG8Xo9hzEwn1Fo8X5dMdR9N
	 D04s3xk8alvB0h0QzWrxOOrlMoj8hZ1uyNvI4voFRBCr52sw3SBwcDPZy1dA8ZMsZhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g6nqdiRs;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LWs8EUFK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41EEA606A323
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 21:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41EEA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g6nqdiRs;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LWs8EUFK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797543646;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=pOKbz1AgSgi5cLPuwDajlCs76uxpBtgcC7x6ga3X3mU=;
	b=g6nqdiRsJHVhLL5EqT6yJn99CAeC2YPJ60z9pDWKJcnnp+C1zG7nSDiPB9z4v1PIW9SMus
	Gs3irBxFXEboS0q9G51UvLsWd3A8wn7EwxZNPzCEkmyxE2xSb8V2PAn5K6/I2xqApgAjWL
	vVJtkTe49ZAiQ5wfiOEx6b1HB6BGXqg=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-86-Hvd6CsupNUm_zOTOCm8flQ-1; Thu, 17 Dec 2026 21:40:43 +0000
X-MC-Unique: Hvd6CsupNUm_zOTOCm8flQ-1
X-Mimecast-MFC-AGG-ID: Hvd6CsupNUm_zOTOCm8flQ_1797543643
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so149354485a.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 13:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797543643; x=1798148443; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pOKbz1AgSgi5cLPuwDajlCs76uxpBtgcC7x6ga3X3mU=;
        b=LWs8EUFKiREsCt3pCUaORiMM8EBilIw4k8bEt4Y4XWjpXCx/uGllglk4lebMxcg10p
         KKahC+gFApyjdfk91Zl2ub68IAL7WV0aUS2Wg9wbjF8wod5Um70oeEX0Q/77H/3hHKHT
         Njz7xxqryh581Aw/T7XYIT508zghuhuRcH1nDd6uU6xwGtCMk4MTA8qwasmVbjidVQu3
         hFY4XTLygQ3gH++XCf/GLDo/T5Ys5FiToFEwiyKl/qAnBD9YrdRFCmaGwbrE4MBPswph
         jhcujWVBlRiMGXVM28YR18/rmiT/DiY7DA+Dy5RUC9Rnt4M1OXRl72VFBQWJ4TQxJM5e
         xyaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543643; x=1798148443;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pOKbz1AgSgi5cLPuwDajlCs76uxpBtgcC7x6ga3X3mU=;
        b=U2TLbeupCMatZ4XDWQLzlDm/joQJOoP5cv6fdjSFS4Nrnzzhrxuz8m6bUheUGKa1zY
         YIiNf84Y143/9WgKhiznsdAfC3lvPeS0BK638n1YYpCC+u1SwN3Ycv1Hbaz/tq8kpJqY
         wvpJV94AL/n0ztf+RiJP23taabXLWg1LYdkyCIw1qND32USxN8Z8lOBkLZUG6LShSFvF
         z2QWDQKm5cduLjNtOvWjp35ykDqQbm9WWbQCASoN1nUgEp4WyJNh1slURoETqbkLWyUk
         CcekuQrdDCqP4N0f7THHx8zJK/xaQkIHPOomcuor0lbINYsmI65QBlkByrZqZVmGKEPy
         UTyg==
X-Gm-Message-State: AB4q+uHpGyObE2wGeY3iDewbZWhmunD+L/eYMWAdJNA/V7ghsGuj7Jf7
	gCduVmJJ0f4yoiRmqigqU8R6KbC+lvhWNBwcErEAu9XNIuqGMZNoT3U1ZvDHU8nZ19PjPDOlaUb
	SFf0hU6l+sGKeUZ70XmIIEPT2/Gp0kNTvr8S5F7dLilbavo0IBBQMhg==
X-Gm-Gg: AZFdTZf6xWKxhTGkh3+anFIoxSyb+ES4XlU215vbJRwWY2ZMHlPZP/uX04xSfk/dczd
	WBaiqV/aoYj7xwIX3Fk4+jUBMh33Dj0c95f0p+DPW3KMjcAdc1oBpTRpeij/VIGAs9HSSbryGvY
	wfA/FhYOe2TkBho5RCLOttOr/Z2pubZJUeY7ESVmcbhZP0szZDAlaIbMtuxhBukDX2Eh7fu/5td
	VxCH/Tw58PWlgKdDt77+uMZabv42tdMjNgoqQr+ZeOAmDLLnfNhAiVF9QCH/CB3045IJqBlnIsk
	ZvrVPKNdAZBJqT5LtxWl9VfF8QpSH8x0t81TcqIfPofaqvTMLIcNJROP7mZvtaNSvNW0pvOppUN
	H6KW+jbW06NgQaFtiSzFxEC0gIt/vKijx+Rk+mWV7ORL4wkOTNoXGrVqW+QfnrV27uMfwAmOpjZ
	/8biHDF8f9VA==
X-Received: by 2002:a05:620a:4005:b0:949:60f3:1cdc with SMTP id af79cd13be357-94f0ea77f31mr623484185a.10.1797543643119;
        Thu, 17 Dec 2026 13:40:43 -0800 (PST)
X-Received: by 2002:a05:620a:4005:b0:949:60f3:1cdc with SMTP id af79cd13be357-94f0ea77f31mr623477285a.10.1797543642506;
        Thu, 17 Dec 2026 13:40:42 -0800 (PST)
Received: from jkangas-thinkpadp1gen3.rmtuswa.csb ([24.20.139.33])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df62fdbsm509522685a.8.2026.12.17.13.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:40:42 -0800 (PST)
From: Jared Kangas <jkangas@redhat.com>
Date: Thu, 17 Dec 2026 13:35:59 -0800
Subject: [PATCH bpf-next] bpf: fix incorrect type_id example in comment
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-upstream-btf-typeid-comment-v1-1-7ee7186e36a0@redhat.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrDIBAF0KvIX2egGhLBq5QujBnbWWhEbUkJu
 Xsg7wDvQOMq3ODUgco/abJlOKUHhfDx+c0kK5yCeZhZG23pW1qv7BMtPVL/F5aVwpYS506z12M
 MlqfRThgUSuUo+70/sZRImfeO13leEVOUBXcAAAA=
X-Change-ID: 20261217-upstream-btf-typeid-comment-6a13fc7e5375
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>
Cc: bpf@vger.kernel.org, Jared Kangas <jkangas@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1491; i=jkangas@redhat.com;
 s=20261116; h=from:subject:message-id;
 bh=hmZ+LkYrbpOvNU5fPZ2Ql0SC/IUeDEMBOBmCIgQcIuA=;
 b=owGbwMvMwCVWuOLFbN+O31GMp9WSGLJVwm78X1n9jW1KQr/z/+c/PYVvaGbtv8xmZXCKtVuVd
 ZtEMo9mRykLgxgXg6yYIstX2eBlvb7VIn1h+0Jh5rAygQxh4OIUgImcLmNkeJ2YtJFrkseiPVvn
 sX6dsPrYVeOPO3MSJrSKTzxRkd/RLs7wP5p/l4hy1RTJ7XuaI3/M2cvQ+pzVRaohVqfqREFU98c
 EPgA=
X-Developer-Key: i=jkangas@redhat.com; a=openpgp;
 fpr=F51D53A68D4D7B148E56BE5571A8E89B4D88FB5A

The top-level comment in btf.c claims that 'const void *' is represented
with

        [1] CONST (anon) type_id=2
        [2] PTR (anon) type_id=0

However, 'const' here modifies the void pointer, making it 'void
*const'. To correct the comment, swap CONST and PTR in the example, and
update the surrounding comments accordingly.

Signed-off-by: Jared Kangas <jkangas@redhat.com>
---
 kernel/bpf/btf.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index e52015047e1c4..05410ea024008 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -81,12 +81,12 @@
  * but it can also refer to a later btf_type object.
  *
  * For example, to describe "const void *".  A btf_type
- * object describing "const" may refer to another btf_type
- * object describing "void *".  This type-reference is done
- * by specifying type_id:
+ * object describing a pointer may refer to another btf_type
+ * object describing "const void".  This type-reference is
+ * done by specifying type_id:
  *
- * [1] CONST (anon) type_id=2
- * [2] PTR (anon) type_id=0
+ * [1] PTR (anon) type_id=2
+ * [2] CONST (anon) type_id=0
  *
  * The above is the btf_verifier debug log:
  *   - Each line started with "[?]" is a btf_type object

---
base-commit: 76baf919246880becc4ab46566c88f68003de31a
change-id: 20261217-upstream-btf-typeid-comment-6a13fc7e5375

Best regards,
-- 
Jared Kangas <jkangas@redhat.com>

