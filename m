Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076203;
	b=am70/HaSaGngZxBepma0rx5Y4pLmplDNduJLujuc18IVaVoy73sqIdKxpvvyRnfAzMhx
	 9EWwf0LQdGZGtQcUlvAnxrKNlCQCBFc5ODOFTPoHCBcUYU2t13Yzg8SgeX0SE+bZtoaca
	 v2/lriYOVMl+PswvgbKgYBh3yQMFGt9beZVfxDar9R0QjhjGt5QmUGTCh8WBH+DqPOVYx
	 qwKquyDv02IWaKCid+IAbSCcJXoYRDv4OwCgMkjx9ImnNfOflLnGDjO9TFBhpvqR78ty4
	 VDs5u6SwYUJXQ+7hLh3AE2q21sugoK+U3XmKdL+4DTuL8LM1mEIsyYRsxLx6/D/Qg6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kgwewPqHXLWmM2LyYGcmQt9tU1Au77refe9bUwkaAIU=;
	b=IR1f6zGtY5YPRB5z8vp3N0sfSAxxeiLXTKpVehjpMJ/WQks88NMemksQ+c6BvygO6mQg
	 T1CWqnXDTm3zAXYg48QNtjEVejH3DdY2LUbA6Xm95saZIeJfyWdbVv4TGiUhQVKuXRHUN
	 WO4tlW0v+eW9i6Mb8TiH7cpA2MBd58nqnReu4IPF5oxG9irS4lcbLFGatuW+qVIb4Zb/5
	 XmsjNG5BOrzIIaObeevOcLEV9EIE+rriFTYHaeJGezD1MOpSYtSUgcW4jWjpyuEnAfjEw
	 AFMa0w+4VmPg/Nb8tgiqoIb0ZbmjxiAJEQhePyeENUiZfIcZtCqCeHvBi/hGrNM5OdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=o89e93UO;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC91606A33F
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 22:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC91606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=o89e93UO
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-15ea896ddc8so18094175c88.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 14:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796076201; x=1796681001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kgwewPqHXLWmM2LyYGcmQt9tU1Au77refe9bUwkaAIU=;
        b=o89e93UOmkqAN+hrADDXS1kafhF1cvllox3c4AkFb9tiBq0RG7SvarWtQBNIObEXhg
         MOkWubU1g07z1dCOvE+y3vexhKmgD3wPPlLrs/vsa0ZkXps02zUDfXgXoDpO+9r1Rn9c
         c4uTbhn03joYd3+ghClgrn3eH5RXP8Qzky96MnaVtWdJsioGaKArNUe4nKQQ1wfarU8k
         oPAWYaD0d/4t6jatQvTFuuSAKuEQRHlnXuYwY0Em9ixgVOCHY9p9F/hq+/Hmf7feBv0b
         mNKGTXeEdfWtPX3Frr6CUjJPekPIxqXA2EZ7+brPqWat06mojv0rya6GotqkO8M/y99F
         H3UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076201; x=1796681001;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kgwewPqHXLWmM2LyYGcmQt9tU1Au77refe9bUwkaAIU=;
        b=Cv+x05CGGsDcSWINgbJRuc3EuXAt+YRTPdOI1xU/92Y0HQtlvlKHBTQ6lcPNpxvZF2
         l1bv3KvZDXv8I1noNizTobpkxx/6FJ4mDdXtUjbpI3V2PZaP/DdzdWyggONkiOUJp6Ue
         uNURIbRQ1owvsqaykTX2m8VXF9Wke8BGmOcaOIBLA25MgYwRjqFudCDirQXNvORvBoz4
         lTXtFzhSn7xDS8Xz5CUHBh96Dn0B2F9x6wxW6X1U5d4CvnOsjbqscOWj4xJzl/fw3oS0
         NyYZz970I2YWi4uaLxBRfPlaN1zboPCGVQgkf/oFwrWsdGgpV5jwedME9tBiX7p3Sp6X
         XoSg==
X-Forwarded-Encrypted: i=1; AL+hErH+A5OBLQSAEfNCdbaeHKCZBEwP8XjHMBngMZpTn2vaZe6FQN4djvFQROLGa7u3yeAEftc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cZ/lx1uyeJh7um4unGjxL72xYzaes0v4vHokoaW8xF8ZUrw9c
	VJm6HLcNxhH8am6GlfXnC21OJ1uXkAJRdfN4lwl6dNM9N551OIsrwutyOVY6WA+qbA==
X-Gm-Gg: AZFdTZdOnDVaVzfTXXzAKUihKcH8ZWIb8Dmx8zlwOxKV+6zrkCukLLVjsuqs+QiTiJA
	Ku9fQ6TrU0Zb86mCbC+iAR4OHMAdWdjbcXTwhKs+l1KrXI/24CigPrYXYIvADMxIua2eYsCmoTI
	IUN3yrfQWaceww5uBwHnfzeDCl/8VUrN8rdLmrvxxtt23bjJEDspzUejMaU/QyNyo30l0TAj4Hm
	a7Ydkrdt/dX5LNWKBlv4Wpcg4rOi93zgOWtDkNbULIqy/XAlh6hNRjhqYDaRejfTc45kW4PYmPr
	wBLEAkRPFojwq68KWpr82LcoBgJ901WH9yJMYpPvHgK5DhNEEqhGJ9lYn0KsE5v2nypFIpzMAQJ
	fqr8bf6vZa73QttFeuHDNCMnfXdD1xCb8hFEk5aXT7I/yhIGZzzcm0nCJx2oCrTeqtVcrYdC9j0
	ikHx5L9eERtk05cwlmQxvbFYD7bKkxGvMf77+JdyWwdYHqPNafUMCGrcrSeak0wNLM3WLB/UQyU
	6EgSVpx+AUg1BcOqCQkP7ssmIz+A89encLwTaR2Ifzw1Rt2uEZskX0bIIbJ8uNUNrhORSDg6sS6
	iV8SndxUl7j8VK4aTHSfPh75ZfV+gAoiWBKKIdtzQORyHJP4j+HRVXe981ep+iO6sy6Rmvtlsax
	7KgFcZFT01Fa/QHc=
X-Received: by 2002:a05:701b:2051:20b0:1b2:4998:a0df with SMTP id a92af1059eb24-1b5568fa273mr34178950c88.35.1796076201213;
        Mon, 30 Nov 2026 14:03:21 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm28885641eec.27.2026.11.30.14.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:03:20 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	co+86678873d3803945@bugs.sh,
	co+9a1ebd50dd939705@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] HID: bpf: don't allocate the event buffer for an unbound device
Date: Mon, 30 Nov 2026 15:03:15 -0700
Message-ID: <20261130220315.659533-3-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130220315.659533-1-xmei5@asu.edu>
References: <20261130220315.659533-1-xmei5@asu.edu>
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

hid_bpf_reg() allocates hdev->bpf.device_data for a ->hid_device_event
program even when the device is not bound.  hid_close_report() has then
cleared the report enums, so the buffer is sized for no reports:
kzalloc(0) returns ZERO_SIZE_PTR and allocated_data is 0.  The next
successful hid_connect() keeps it, because hid_bpf_allocate_event_data()
returns early when device_data is set, and the first input report is
copied into it.  Attaching a ->hid_device_event program while a
->hid_rdesc_fixup program keeps the device unbound, then detaching the
latter, rebinds it with the original descriptor:

  BUG: KASAN: null-ptr-deref in dispatch_hid_bpf_device_event (drivers/hid/bpf/hid_bpf_dispatch.c:54)
  Write of size 1024 at addr 0000000000000010 by task exploit/87
  Call Trace:
   ...
   __asan_memcpy (mm/kasan/shadow.c:106 (discriminator 1))
   dispatch_hid_bpf_device_event (drivers/hid/bpf/hid_bpf_dispatch.c:54)
   __hid_input_report (drivers/hid/hid-core.c:2150)
   hid_safe_input_report (drivers/hid/hid-core.c:2227)
   uhid_char_write (drivers/hid/uhid.c:609 drivers/hid/uhid.c:767)
   vfs_write (fs/read_write.c:665)
   ksys_write (fs/read_write.c:719)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  ...
  BUG: kernel NULL pointer dereference, address: 0000000000000010
  Oops: Oops: 0002 [#1] SMP KASAN NOPTI
  RIP: 0010:memcpy (arch/x86/lib/memcpy_64.S:37)
  Call Trace:
   dispatch_hid_bpf_device_event (drivers/hid/bpf/hid_bpf_dispatch.c:54)
   __hid_input_report (drivers/hid/hid-core.c:2150)
   hid_safe_input_report (drivers/hid/hid-core.c:2227)
   uhid_char_write (drivers/hid/uhid.c:609 drivers/hid/uhid.c:767)
   vfs_write (fs/read_write.c:665)
   ksys_write (fs/read_write.c:719)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Only allocate when the report descriptor is parsed; otherwise
hid_bpf_connect_device() allocates it when the device binds.

Cc: stable@vger.kernel.org
Fixes: ebc0d8093e8c ("HID: bpf: implement HID-BPF through bpf_struct_ops")
Reported-by: co+9a1ebd50dd939705@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 drivers/hid/bpf/hid_bpf_struct_ops.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/bpf/hid_bpf_struct_ops.c b/drivers/hid/bpf/hid_bpf_struct_ops.c
index c90b68956cb3..1039adeac8ae 100644
--- a/drivers/hid/bpf/hid_bpf_struct_ops.c
+++ b/drivers/hid/bpf/hid_bpf_struct_ops.c
@@ -216,7 +216,7 @@ static int hid_bpf_reg(void *kdata, struct bpf_link *link)
 		hdev->bpf.rdesc_ops = ops;
 	}
 
-	if (ops->hid_device_event) {
+	if (ops->hid_device_event && (hdev->status & HID_STAT_PARSED)) {
 		err = hid_bpf_allocate_event_data(hdev);
 		if (err)
 			goto out_unlock;
-- 
2.43.0

