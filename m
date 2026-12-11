Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005054;
	b=HkUxNENT/CwjpE1Uy5XhBaPkOY0DuJgLefF0BKlMo+23w1NnL/Wjr5V99c9UwPSp57Vg
	 Pqc5pXnNUzLjMftBQOGSH8Pminti6fA/pP2MOwm1Fuz9DG5LCwduSBfjUw+hukxPNyPX3
	 2Gl/jR6M0oW57zKT71TQwpkmHJeGXFH53IHoQ73bGRloQ6Zzh+Swu+XsvOhOKqwhF1Q/q
	 kOXXSRDSr91wabBort8Zgnp1q3C20X0v2uHJfcJqFaOu7qiVqZEfLGxoADbsxASic06jI
	 s9FRfqj7A9QhjO2zDwWwIL8h8xN2AIQ1f43ru+kCtBCu/U3hMbYHAN5vlQgGhUtPX6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=WL6NPf6T50NWF9m//M8kLsSng+57/waCuEheIt0lH+I=;
	b=CoFW3Z+fuUGW/DJQaycb29aWcgT2/kcYZbffMnCqMRttZnZBEYR5UA05hg/oe2pY/+b3
	 HWnHg6YtUfD1ObJPqIlllnkbrxBask7L9sFmUcFQR+3tdgRMWKAMVdgiJ0sc3GBFacJQS
	 n939jQROQ7yxk8aOgu5CsV0iDOa3iWD5yjo27s8BXQ84PUFvZOwwaoLTfVY2/xJzBWsVW
	 bCbkWvZYWeO61SKF/e3hP6Woyk+4d52e/siDaqJWFbKiXutzoCL7UsSHylm4a/loeD3MH
	 ObcqkVnY2MsPWOsPJ/MnZntPlgAIr8bKDgOjEO3h+EnGRHrCEOUOubZqzKaoS2dohMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rb8X4sME;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C08B606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C08B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rb8X4sME
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-5725b4210ffso478962b6e.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005053; x=1797609853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WL6NPf6T50NWF9m//M8kLsSng+57/waCuEheIt0lH+I=;
        b=rb8X4sMEJv0JLqgABsSVa2rl92Rrc+SpU9R6TzlLMVwZwzMal7vCFy5Iv/nEWoS+ho
         tFAh/Id5rbchCJCHPik2dhwKV2tkfpCQr8HeqlJlgKNRz1Z+RkPf1j/bO6SUaYzx4PRz
         HNV3W8EUqH1SFi1+CE9OU0u1gF0ZV+3UWWajt2qWkP4f6KQqVbcXugINZ90gHqVbMB40
         PyiQ++rcZhg7uUJBsEdiFqCHloCmRw3zGfl2bVxUvekyowtHqG2dkqCFL5FeK1OpTJcx
         6qZ/MO4W+Cs0DAWABdkF0eHbNFeHinDAQCtaz2jALZ8wkVIF0dlyDACsvf86SqNKaUgL
         gBFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005053; x=1797609853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WL6NPf6T50NWF9m//M8kLsSng+57/waCuEheIt0lH+I=;
        b=26a0jmBZGqR/fV8Q8M+wWLIFf9iopHFLjghUh+p59YaprUBB/LTKE5tf543x9P4E3G
         cjMqI5+sl9mcfH5jvgtWJXv5LGVz2r9yw/PQjrxqMPugSt4TWAoUueyjjcjRvgX7d9lI
         KqJbYfcnMFCuDwVfDEvHDUjKfmmzujNdwSICvWhseRJ/J30ZRi0VJgR+JTIXx+evjvIM
         MjiiOjQCbUKwNWDW/aGjeP7PLbkcbnUBmBKuomm6g1X5PO/GyMHc+AqN7VhSGPshpYZP
         BAGU8ZWHS4MRYw8Ch+jdoI5IU4+yajLtoHImkoqwA+D5b83233JknZsyJmR/szK6/19N
         ivkw==
X-Gm-Message-State: APuU4Z+Tx3XCYMSW1rhIEWxMBjmXLBJwWXQMFSrgQX0SPVeQPBy+dnh/
	V36l1mxGRdeWHHm48CWmX4iaZGnBRV0qABmoCcvBBXkeAEmAs5YXz/edt+/Fu2+yuDU=
X-Gm-Gg: AZFdTZdhU+J9IEcDS8K7f4GGwH7laAlSFtxLyy855XfSbsL2Koy/wgsQOPoUudT7//0
	HoAavsw+lassLP4Y2CGfRczVwQvmAqDBg7X2qiXKXwdx1b1YSTUvAcINRywHrorelhAAqeFJTGH
	WOtzFOXpxURGzr4YRlQZb60uV4rUvsgGZb5PGlhnKTuc1y9UCkusW4dl1ZTzOnj5AmFf6HmaO/s
	0cG30AA/oRjA7t96ex6MBBpfzEjW8ndNz0816X1l5y9i1N8pzYxTp6mazUww+umJj9iwi/EbJ6F
	USnWx2rQQ3ydUrbW+R/4NHTWh9H2QmLQ+02bkrzh4NUmZU9VtIknHw90hs0hauctxfua5SpvDDc
	fKgjrIySqtnPIh27A8fxx1aZO37qgBPku1WSDoSeAkSY6NfkpCF38F6NcWZuBEUOv14UroQSO5k
	DsZcuuAuX8dgOxrt7z+49q/q2zZ/V6r0g35mR/CwJABFPZd+WHjtQmZxf3D4TW8WXeHYyF2rAf1
	m2Lg8NH/08e02J2lqpiHvoW+u308kEKlQEEXW4ls6Re6VzmRa2VmR1G4w+5rS9UnL9gcQp8vDri
	n+Wsy2UVEdlWdcHbnLqI2pVJA2rbSbaVlsWU/arwNoOtZR3f+EtVSDpmGd5VNCFyuOu4zcmkmsP
	Wl5/W95c0UUrMcLmBQncnqWcdDKNH4ntkJ2k=
X-Received: by 2002:a05:6808:19a2:b0:4f5:eaac:517a with SMTP id 5614622812f47-57fc5f8247emr3659341b6e.1.1797005053276;
        Fri, 11 Dec 2026 08:04:13 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:d::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fce0dffd9sm1276209b6e.7.2026.12.11.08.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:04:12 -0800 (PST)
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
Subject: [PATCH bpf-next v2 09/11] HID: bpf: Fail the operation when the kernel cancels a program
Date: Fri, 11 Dec 2026 17:03:52 +0100
Message-ID: <36ac8304be44c90f3c21d0cd093e07ef612e1fa0.1796973424.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796973424.git.memxor@gmail.com>
References: <cover.1796973424.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3689; h=from:subject:message-id; bh=a2nQnxRNiGhv9HqSjFmWrrGz1OQPyU/rrHxPyuZGtmE=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVt6caGTTfz6TrHSevGvX759aFWZ9tj521HHQzndySp107nO +MzuKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwES6VBkZdh7oud4/XXtB2IsLZastUw 9wXatRkHsk/3wb77cn5/ZnzGBk2NpT5ho6+9yJRTJv+joPma+csnan9+wfqiYXr06a9WSHCBsA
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

