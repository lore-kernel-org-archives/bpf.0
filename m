Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968263;
	b=yYXx+Sx0lP7tXuYoBsiPJG6h7WzA1cHbqaxnZEZyOKWKZoM94LOhZl1UnKu5K1aofjb0
	 dQ80bsIBzKfTQQK0ucNy+9Y3PM7VRUSVBegAByMSGIQaiuzM0Q383KPRIb5oykMxYYLMp
	 KCEeiqQ61LOW0ygCfDR1+eY5ZRyHKPVEnSfNPBJV8SjfWTz44RXejULjbT2QKM3pvk/rc
	 KrBjwi7So30cT1O+BcG+yX5dQDdOvB8uCbHUpCk0EhOUOfKbrXbbVqFSphjnRhLuFNBbe
	 psSVE3OkjGiBhZjkMgFvxLN4eIJbfnHA+B9c7SgGh3gfRcLBb+29gfFdeyx00vjLcMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=jDX8V3A1gJExGC+XP38joQT1knQTonY86++MrX1Cx5Y=;
	b=Uc+G3GSm4UCxxnEWoz/CP1sPQeILQawUDLgW3CO74lpSiY+tXNIlfWyuHmVgyt+kYAED
	 NHUCPy5DxpwZ8jBYOfffsTADvSSjs07fE1ieH5a3xWAx1Rc60fFmBGgs89m63QZXzYi2B
	 QKFO2JIOWlvHm1eEHgbJN/GYO5xu0JkzYdQW3UWWL+JVHUcH6hRxGvntL11eNx3ixXlMK
	 0La2fmteA52AaFsxuX2rqeW0ZKliVv/7KuP699Zpttm4XrRvI6xLTs+eBmpRXs2iAX9tZ
	 lKIJDDkDvFiGWvjAEUk2lM/EphnW4yARvW1S90ff60uGtQGwg8uvir0OfdQbp2vFTcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RasL6pJD;
	arc=none smtp.remote-ip=209.85.167.194
Received: from mail-oi1-f194.google.com (mail-oi1-f194.google.com [209.85.167.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D09606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RasL6pJD
Received: by mail-oi1-f194.google.com with SMTP id 5614622812f47-4e4a4d77e5bso202151b6e.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 21:51:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968262; x=1797573062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jDX8V3A1gJExGC+XP38joQT1knQTonY86++MrX1Cx5Y=;
        b=RasL6pJDmdvz3xZ2FcQjQ7pd5UBgMkOcyDjHfLwHMY0EgLnuBTEbYIHwXbG8q4rVP3
         Aeyg4buytEr4wXr+AGyGoXTV31scli5WkXGo58bRyL2YD5rip++30xr21AcLdq+337g7
         N8Vc6NGAt8iU8HRjavMzA83eyVZfLv/UDNRqlZiMw3aNMlf+C+TW8P6N9zN2aBjjoqWa
         w8zspTfv2qh3wBjRpJjfV+czRXqa4H/SqV2XWExNj/Gt62omhXgrJ9sKUw/+Op6h2tgE
         klsMbXrCAiF7z8kqrk+RsiF6y3LvNiN89GDgJ2ip9ifbRuuBDEBEWImyR4qkY0PZNZhz
         nMcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968262; x=1797573062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jDX8V3A1gJExGC+XP38joQT1knQTonY86++MrX1Cx5Y=;
        b=WZQdc5hY4+BALgo9ACf4nWA7Ku720skVI4JfpyGmwWXk6HUq1P3MXvgAlBCrUWkuW1
         NV05CjidcClY7SIEn4bi4224IJHcYKjiRRtmQEZDKlo2mMYV6UzJWEuXyDgwTXmhxCOu
         zV+3FSmgcrdnQtthSnzqNgzJIiusVNCfN3akwYF5V7oTZra+wIcdAW7WWdsQAjj0mgT5
         XhhAwbtzBghOglTygkjtVJWorf/xx7b3PZ8jGTN6Xr3EvIE8pDGM7rolTq5lRTOnDvg3
         uhMZ/1uKghwBsapignXJrCufljB0EocaKnCzvMFj3tL79j5FRheAkZWDB6L12zSDtBJQ
         VJBw==
X-Gm-Message-State: AB4q+uHy4PYgvx/qgYW3mIwrDyZB5Qmzes6HPYhzCkpgjc3sWH6n2B85
	3gGm/yvlTFkPY97yt9XIIxr5GGfEZJ2zrfqZ39mhcx44JCsMlkFz3Mhk1qeGxoMLoSc=
X-Gm-Gg: AZFdTZey69Q+Jj8B4k8tYmWgfQK3k7uBc0BfBWQXNcAsyw+aUXcDabzpnDsUKeW5erc
	HXQQcnd+4pQYNVMTbnHzjRDbu2iThIEW9rNurx4EYeMxE/5Brt2ugUh389UeGoCk6Gr5petgMF8
	nWVZsm+O22p73r0Kp7eijhUgcryC5sTNQZkEMSb0ffa22o79Zqysf27U2ZSTfbWWus5OgvqSdql
	wa3DdUaZw5bgT7SslU9fBVAdIr8aF07Y+iZ/08k6BHaFZr/8Sv1IracQI615JM8+12/fIaipGnr
	z5PMD+5rzXs4CCTtacTfAmN2LeJCYLI297E5TIzBouRXSyqKbByYH7g1UwYrwHrG32B/rD9SozJ
	0RAfyOeUwUwYWKac2ZlKwNDWCEYm887D4O5Tj5K9i2aW/UF6WYugSPPq/cyKUTYcaKfYCVkBkvd
	jlVfDnE30ZuIgL8nn3Ef/ZyRQ8ojJfwCZA/YB4/InVaePozfLXFO7+Ilywp0+LJQJMVxMRIOFvk
	0Wv+wlSgmlNyFZKpZut1AK5bgm+MMGTK47PyuaBQ0bcqCa88KSpYx25SXF8RBseLT18rVzb230U
	8tDsjOL0ZHb5ktUzSn1Ewl9S9aiQvRrX6fy2T0tefn3XYuKVRr4I8OQZSLUqtKafxsRC0v6Qncf
	MiK8ijYFMN77bOfy6h8rQV7d1GWvrhuVklmBp
X-Received: by 2002:a05:6808:5089:b0:55c:88c:dbf0 with SMTP id 5614622812f47-57fcf4b9821mr421439b6e.28.1796968261952;
        Thu, 10 Dec 2026 21:51:01 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:70::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fcdee1fe4sm460973b6e.1.2026.12.10.21.50.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:51:00 -0800 (PST)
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
Subject: [PATCH bpf-next v1 10/12] HID: bpf: Fail the operation when the kernel cancels a program
Date: Fri, 11 Dec 2026 06:50:25 +0100
Message-ID: <5a5cb3e64b0c893c0739713fd6a12505974c6748.1796968068.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796968068.git.memxor@gmail.com>
References: <cover.1796968068.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3773; h=from:subject:message-id; bh=goE5LjK03DA0d0nTCdgZHxWB9Fc555fV/f4HBGw9SZU=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVu6r+3g0U0Vc57/FWAp6pug+aUwWWb7QvuXc+qSon5vuDDp X49oRykLgxgXg6yYIkvJ/31MxicqfwfaLuOGmcPKBDKEgYtTACZSEsrIcF/eNcBdwOy23ce9E5Z5BH +3Xmv0XmvZXkZfy8gvog8n72dkuPHMsbvp+AzL52w3Jm2pyDvjJbylUV/mIJN84P1Xu4rW8AIA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently a cancelled program of hid_bpf_ops returns 0, and 0 tells
hid-core to go on. hid-core goes on with a buffer that the program has
rewritten in part. A fixup of the report descriptor shows it:

  SEC("struct_ops.s/hid_rdesc_fixup")
  int BPF_PROG(fixup, struct hid_bpf_ctx *hid_ctx)
  {
          __u8 *data = hid_bpf_get_data(hid_ctx, 0, 4096);
          ...
          data[4] = 0x42;
          while (spin)            <- the time of the program is up here
                  ;
          return 0;
  }

The device is probed with a descriptor that has the new byte, and nothing
else of what the program was going to write.

Implement ->cancelled_retval() for hid_bpf_ops. It returns -ECANCELED for
every member, so a cancelled program fails the operation that it was
called for.

->hid_rdesc_fixup(): With 0, call_hid_bpf_rdesc_fixup() gives hid-core
the copy of the descriptor that the program wrote to, and hid-core parses
it. With the error it frees the copy, and the device keeps its own
descriptor, as it does without a program.

->hid_device_event(): With 0, dispatch_hid_bpf_device_event() calls the
next program and then gives hid-core the copy of the report, which goes
to the driver and to hidraw. With the error no other program is called
and __hid_input_report() drops the event. No value makes hid-core take
the report as the device sent it.

->hid_hw_request(): With 0, __hid_hw_raw_request() sends the request to
the device, with the buffer of the caller as the program left it. With
the error the request is not sent, and the caller of
hid_hw_raw_request() or of the hidraw ioctl gets -ECANCELED.

->hid_hw_output_report(): The same in __hid_hw_output_report(). hidraw
and hid-input fall back to SET_REPORT only after -ENOSYS, so the report
does not get to the device another way.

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

