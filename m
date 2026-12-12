Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034215;
	b=0FX3RQMKjDxQK7aMCTJ4UwV50Sk3nmUSHqgNPNUx+Qmpxexc3RQDNT+01Q9R0KvDTbPX
	 WoD/xhmUZHHl/vTKsVqyZWiu7P8fmsN5N6UyMUAdEljnVfQ+z/QXIzmyunaDoj4uJCgdP
	 WhKqrFAZWNLFbwzquXQ/UdyP1JYRj4IAR4LJQPSUp15D5MqKnktmXcaxKoEIYNgWSU5oJ
	 ERIeNdVhA9hMBJ2BNTvTc3zDoTvAgjEElrofLSmvRmSFV6Z00lfmEkG1lGhmRK1SEeLzQ
	 CRr3kMz7d7+oNdMzjZ2HI7oDGnpnicAhV/PsmB6QJVgbnUZ9AQ30kSFBQ8o8A839SZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=WL6NPf6T50NWF9m//M8kLsSng+57/waCuEheIt0lH+I=;
	b=RDXPKIHkUpSMjbpqlJ8W7t+HXY9TsU69S2lkVb/iffaMklVVtTAlo3B6YD9aRdGxFBKZ
	 sLDTt2tg1HZruaoSm768gPdfLuq3fDr58/gvRKDpwsFyrVCOEqdnL+i5KLGYsmmDt/c6B
	 DyefrREB591tNfAxHiQiCPyiJHPq6uvhR0PdtWQiaIvqftIpyQ4y4Aod8s4ixehFIdGHY
	 Q3M9Gi7HtADkIU/JMCUZkO0TOKDmrNsmKGHup017Krhh/EYqulpF8Ls00PY28H8JVeIjO
	 DWhwm5FDYuKzaBIqWwPsiVXjUcWNtwjb5+nhbe7sK2nDX+ZAJTIfj35e43G+kp47Ipw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oht6K3zF;
	arc=none smtp.remote-ip=209.85.160.66
Received: from mail-oa1-f66.google.com (mail-oa1-f66.google.com [209.85.160.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53712606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 00:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53712606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oht6K3zF
Received: by mail-oa1-f66.google.com with SMTP id 586e51a60fabf-46556b9e02cso995017fac.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797034214; x=1797639014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WL6NPf6T50NWF9m//M8kLsSng+57/waCuEheIt0lH+I=;
        b=oht6K3zFy5znE9WJXz2TxF8IQ7OQSkOgvQqd9Fko1cH9TvNqjGoJENBnRS1bi/1IPs
         GIZpAPqtSb1iKs4vZaDQrLWtmobp3oRPF5b7l5h4l3mZ+0mtZvVh1QfFVohTwViS4nv6
         h4WZNi4H4x953JRkVrSxVR/Sh/rcJbRvCiU9KhFMdscbTGiVWjLVhbwUIpuG8DNoLLIj
         /BsijoXlF2o5zSWVWD880KxGeco7P7AWuHPGUQFcNmdR2graok60ZitvlunBP9FYO9/r
         oVY9d8obFR7St1PvEAtcI4zHmTw+wSkgMMhAyDInRJNlE8UJjyluCqfo+t70lyMmyIAL
         FAaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034214; x=1797639014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WL6NPf6T50NWF9m//M8kLsSng+57/waCuEheIt0lH+I=;
        b=rhe1o71lxJCqZJzaDiZaxdUuoQeF/lR7W92/Cv6353SYteHy/xAd68649WcshDhMI6
         R7dfsKqLAsznYLXy0nn8NAdTup5A8s0tUfGsdB7YpbiNDet6bwm4zd7/9NStjfF5CFcF
         7RpJqg8xTiYRT/OM21tx9fCfhAbUQyUHcmLTSopiogOcoXql0p0FSojcGNt/i4XvT8aC
         /Lf6pq3XwxqWdgHSaN5W5obZc7fJimF1dsguRO2M9DsCOyF3dn8fQqG4VAtbbDKmSObM
         ZwSju9oY65klSSiC5UaSNwL+vY7mS6p9T1ft1K3xWdSBoy9Ik8iXJRkpUm1vKi3l+8zH
         NqrQ==
X-Gm-Message-State: AB4q+uFkIvXUCUe+9bK6nYHpVVUm5Xb5r+hCQPV7ZWI/MYDZg7utD9tr
	/wenE6E97kqjD7JReuYiZCMXM2KOTWxG/fZPGQZgkemFmTMOdPpY7umvZoz/+nafXvo=
X-Gm-Gg: AZFdTZcrFWqjdz3ZcXfFu1DQLMpGirCg8xM6k+p/ozEBI641hWKtdVeLh1j9lKMVrlx
	Hct/iPBnYiUn7glyt+O2C/3CXnQQ+4u6FzlfPLM1VnJoO5s8Ip5s1nnJ6jy0v2SiTiod8CEqqa5
	DZJi1vx5jflOEINcaFAmxdk0phZ4Lm1Q88/cYU3dbpJqy0D1vjDv84oCHq7S0L9H7H1+KGATXxm
	DCsTIjIlQ6M+FDWIl7bRZ+r9wOqsB1jXJ9SyiLdojhz0yHNVw94lrO0xqdQWUyaKtrFkUSZ4KNc
	liiy49OAK54gkEsu+idfV/0Fb0mXzJaWojyLuAZgq5kaWMHkotksT0xkBlvib03C/WvMU+6hjaU
	AZLigxxHv3TGo480LwLdtAbfke4Ael86D3NTwLSZ6N7KTw0vKzX5x/j7Klg06Ome7AyeS8IM5jj
	D/E35WhzLPTDGVQGhjiDFosIb1PUjcVcSb7CgK6YohGNosGkuTyX3goV/d8MvdF/ar5eBqZoBNl
	1bM2LSz4rpR20CucQ1sLRqHbP/TcE61hOyHjwAbpbTJdjA0KCOqMav9qPiHJNs9hDVIvMir9wo+
	gNMxhvh17sCbllV8BxBYGF4VDnsk4P7Fxx2UO/dTk8PeHp3BVgaoLj1HrPAng+f+j3vp8V1fLfF
	qrktSwct9DHhGXe3nj+hCUFRjc4QB+8DJLWgg
X-Received: by 2002:a05:6871:e48d:b0:4c8:cf91:e606 with SMTP id 586e51a60fabf-4fda761aff0mr560102fac.9.1797034214200;
        Fri, 11 Dec 2026 16:10:14 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:72::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fade79b7e4sm3534606fac.12.2026.12.11.16.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:10:13 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: BPF CI <bot+bpf-ci@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v3 09/12] HID: bpf: Fail the operation when the kernel cancels a program
Date: Sat, 12 Dec 2026 01:09:43 +0100
Message-ID: <28302b461a81d2450530467f6763f72e0c216253.1797033492.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797033492.git.memxor@gmail.com>
References: <cover.1797033492.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3689; h=from:subject:message-id; bh=a2nQnxRNiGhv9HqSjFmWrrGz1OQPyU/rrHxPyuZGtmE=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVumTzT4YKh+VFzIesFPx8Wq9tX/SXKfmPyeL/ifPvukh9Wv g2M7SlkYxLgYZMUUWUr+72MyPlH5O9B2GTfMHFYmkCEMXJwCMJGGRIZ/Wk43rzButLZ52W+s/vhsZ0 S5rN9fXZPO6Kt/hCc8Dti4geGfyR7NzrUx0Q9jQ//22s9Ku3LFfN6nyLmKE6YHdS+RvPSKBQA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

When the kernel cancels a hid_bpf_ops program, for example because a
loop in it ran out of time, the program returns 0. For hid-core 0 means
success, so it carries on with a buffer that the program may have
rewritten only in part. A fixup of the report descriptor shows the
problem:

  SEC("struct_ops.s/hid_rdesc_fixup")
  int BPF_PROG(fixup, struct hid_bpf_ctx *hid_ctx)
  {
          __u8 *data = hid_bpf_get_data(hid_ctx, 0, 4096);
          ...
          data[4] = 0x42;
          while (spin)            <- the program is cancelled here
                  ;
          return 0;
  }

The device is probed with a descriptor that has the new byte, but none
of the changes that the program was going to make after it.

Implement ->cancelled_retval() for hid_bpf_ops and return -ECANCELED for
every member, so that a cancelled program fails the operation it was
called for:

 - hid_rdesc_fixup: call_hid_bpf_rdesc_fixup() frees the copy of the
   descriptor that the program wrote to instead of handing it to
   hid-core, and the device keeps its own descriptor, as it does without
   a program.
 - hid_device_event: dispatch_hid_bpf_device_event() calls no further
   program and __hid_input_report() drops the event, instead of passing
   the copy of the report on to the driver and to hidraw. No return
   value makes hid-core use the report as the device sent it.
 - hid_hw_request: __hid_hw_raw_request() does not send the request to
   the device, and the caller of hid_hw_raw_request() or of the hidraw
   ioctl gets -ECANCELED.
 - hid_hw_output_report: the same in __hid_hw_output_report(). hidraw
   and hid-input fall back to SET_REPORT only on -ENOSYS, so the report
   does not reach the device some other way.

A program that calls bpf_throw() still returns the value that it throws.

Fixes: 8a8910aa6ccf ("bpf: Let a struct_ops say what a cancelled program returns")
Reported-by: BPF CI <bot+bpf-ci@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 drivers/hid/bpf/hid_bpf_struct_ops.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/hid/bpf/hid_bpf_struct_ops.c b/drivers/hid/bpf/hid_bpf_struct_ops.c
index c90b68956cb3..3152509c864e 100644
--- a/drivers/hid/bpf/hid_bpf_struct_ops.c
+++ b/drivers/hid/bpf/hid_bpf_struct_ops.c
@@ -277,6 +277,23 @@ static void hid_bpf_unreg(void *kdata, struct bpf_link *link)
 	hid_put_device(hdev);
 }
 
+/*
+ * What a program returns when the kernel cancels it, which ends the program
+ * early, for example at a loop that runs out of time. The program may have
+ * rewritten part of the buffer that hid-core goes on with after 0. So every
+ * member returns an error, and the operation that it was called for fails:
+ *
+ * ->hid_rdesc_fixup()		the device keeps its own report descriptor.
+ * ->hid_device_event()		the event is dropped.
+ * ->hid_hw_request()		the request is not sent to the device, and its
+ *				caller gets the error.
+ * ->hid_hw_output_report()	the same for the output report.
+ */
+static int hid_bpf_cancelled_retval(const struct bpf_prog *prog)
+{
+	return -ECANCELED;
+}
+
 static int __hid_bpf_device_event(struct hid_bpf_ctx *ctx, enum hid_report_type type, u64 source)
 {
 	return 0;
@@ -310,6 +327,7 @@ static struct bpf_struct_ops bpf_hid_bpf_ops = {
 	.verifier_ops = &hid_bpf_verifier_ops,
 	.init = hid_bpf_ops_init,
 	.check_member = hid_bpf_ops_check_member,
+	.cancelled_retval = hid_bpf_cancelled_retval,
 	.init_member = hid_bpf_ops_init_member,
 	.reg = hid_bpf_reg,
 	.unreg = hid_bpf_unreg,
-- 
2.53.1-Meta

