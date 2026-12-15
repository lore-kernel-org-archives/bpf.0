Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364024;
	b=VJUevPPIZAIl+lQ82+tjjiDZttxq+O9fPpa4yckzLXTbQek8is44iaujiXWN/AwaTo/V
	 wkolaB8APbk0xrWaUdQ0MzhME2p2xJkwSr6SgmumMakdOd+lqirULxTquEwuTTZUbtqY1
	 eXgDKCkZehiXRCLuHg/ya7mgg0g0Uy6HPNJ6gGkToDwbZD7CGt4FSz41r3i82XaDml5RZ
	 geofdRfYXiZ83Wi2xkwmMYm15/DGbA63YusH9ZJdvndYOIqm/5+scbwUheZt8k7uAdJwE
	 Noy09UOkfk00/AB5BPhN9a5RY0Anzk5LShaW9kGVL8oUP4tN5iNfuHp6BzinLDITemA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=dK5cicIrH9UnstNv9l4T81UygAwTEKIanhHyXKHuMk4=;
	b=n/2o2rXN7O31jDa2Hka8BGK1eBx1xDFeJ1qGbRzyi0hwVG4OcqVD31uEEeF+6M16UBft
	 K+lE7sNQBj/QlQgcWPkYnOD7fndMcc/GNuVZKOfhYJrXLO/eDa+2jx9nnoaIqAPUVcC/1
	 958uH0aXKzot0BPQ4FlHu0VLe1XT2nvbxQwDJ/fgozxCcBbz4t3dIkpWTwSFrQ+f/Pv/4
	 iRTIluCdglt0v/yTYjh8KT0igAYioYAH7enPG/0ePF/VKlfEXt7BseKjCvl6n/AHhdlsO
	 n3oHAxwMUkigLrghAomNCoSpKJ83fDVPh9qOPHLtGon/4Bcj29DMT+/U6QrIkK5BTzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfLrE4dn;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65405606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 19:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65405606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfLrE4dn
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921d2f3d65dso10131056d6.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 11:47:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797364023; x=1797968823; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dK5cicIrH9UnstNv9l4T81UygAwTEKIanhHyXKHuMk4=;
        b=YfLrE4dnzxLeT7EKjgmxScHupvvDw//dMAVvEefXs8xhqdmQ7wm0H+UgDGI5n2sCTA
         MZKqx12jOj25b/W3o4M+RIM6R3JRSaNF0E66wE/l+Y0+juT6rUKUIjteLM63bo721uqN
         bpfi6k04dnj+cMZv4XjjV0+ixOK1dCx2Ae84nyKN4gMSXUasFBxM7E3CZJXgS+GDHdUt
         QUIPEgSeIZ1AT3UNtl5kc/hzwEi10TqWCS6rm5vRQJzd/gfACZb/y5RW3pvDUM8ey8qV
         Xgt2h8WcDJ8dYTaaHVUiB/Ymn+8iJVbVvyGeOpwjsSwa36hgaCHxoTHKYq64oFpDOCy4
         BhhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364023; x=1797968823;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dK5cicIrH9UnstNv9l4T81UygAwTEKIanhHyXKHuMk4=;
        b=jvO/JsrnLAy1JeQ0VYCkCf5Jo1ZXEoV+X6vK6LuwYPaPiCPN3hXmF31/5JiTxqXtpF
         B3T50VrClSFaiLJNvnNDafQ69/k6AKLPo0HjqABUrlh4FhYG2j2yUmZY6XIwCYMezXgC
         A6GkZ6DaxDYKK4o87u7j3Lxbq8xYwA8nEAjPyaEz9LzFW5UAZ22EA3TgxrENrxgCN0NG
         Pjx/9Qh8s92FHdFUZWWPQhCv1vKB/RGjGKMbcujJJRGT/6V+9+eg9UWT54HIZC8rplkV
         bPvDmyO9EeEhr6aNlCeqe6butxFswCmn9E8T7PLSjgrrXTfS8hpTU2Tj4Ie5Ff8QYUu8
         N8ig==
X-Gm-Message-State: AB4q+uH0VGwCEpxY4X/rNXcm3kjWryzSG10HqumP6B63gZdhXiSARjV1
	PVXeszP0HyQJd/Y59QCNo8gu18c1voX5qNsmWs7H9kCk1b2UDxTPAdah
X-Gm-Gg: AZFdTZcRt0f0tSK4JzsxroAZZXfSnLaa7TVp5rQxzMiKxgM8Y04U5UEPrB1A6iZF4YT
	VctwVWajGsV/PgOeADrgBpoc53/jnUCPYZWvzmlw5r+5KAcEHC4OqX7aK3BQ6omInmFqKOkcQKh
	lFIp0Allpwr9kFz0nK22Gk+W2/1+FsBmUxHrA6xPcBGQfGHs0J21wVsKzi714kIZto2j/PDNMj2
	qyvz+ZS5RqHaOQaR/dGRGoXXZYRJa0DNV2A9oGC6aMTv6FJUeQD56A5JRX5w1arYC+eMH70UOPo
	40L4Y7I/CEI/DXVFdeqOXiUximGmR068JHacKRlX+NSjNUrkDLxkI2H6tZW3615U/9JkI6gX9QK
	Pn4jsUaN4tDnXjOg0htTjY5CcIol3Sd07Tf//1+3W6EHqAnm9k+QCX+FzV7yf36UQtTwujuM7gG
	FFCMxqJ+Dkm37YRcAQm4FkpBzXpKMHx+qGDnUUR9jelIZZf3vw4evFWGxTgSYbP8HsVf05w/VGM
	l/+TrRvKfMk+v8t60IAEfKMGR6kqIb9D1clgtAu87jo4mhMrohJEvw79zZJYi22c52Bgpi5SC+a
	YXKNqCz9ioChkadG2wyk9B1+LIf53H2LExSC++Ln
X-Received: by 2002:a05:6214:45a1:b0:91f:19ef:9ac3 with SMTP id 6a1803df08f44-9243681f4c1mr572746d6.43.1797364023271;
        Tue, 15 Dec 2026 11:47:03 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:1::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm2015656d6.15.2026.12.15.11.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:47:02 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Tue, 15 Dec 2026 11:46:54 -0800
Subject: [PATCH bpf-next] libbpf: Fix double munmap() of vmlinux BTF on a
 parse error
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
Message-Id: <20261215-btf_mmap_munmap-v1-1-a0cfc7d929a6@meta.com>
X-B4-Tracking: v=1; b=H4sIAC6ZIWsC/x3MQQrDIBAF0KsMfx0hDjVQr1JKUDu2s9CKpiUQc
 vdC3wHegSFdZcDTgS5fHfqu8GQnQnqF+hSjD3gCz7xYts7ELa+lhLaWTy2hGZcSO4nLZb4yJkL
 rknX/jzfElk2VfcP9PH+KvcmSawAAAA==
X-Change-ID: 20261215-btf_mmap_munmap-5cc25eb64092
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com, 
 almagui@kernel.org
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797364021; l=2077;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=xTe9fGLhO+4fVjKC2de31mWDU91+9mBGVFBbc4jeYis=;
 b=HAV4knU7lArn7ixesX/54xECymgP7mh/LQGCBB5oyT62V8v7rJTRnPDhYPOp45z5Hp+Ue7CPh
 x4A0AzmI70TD1f9psr810jxp+KhwTMSojfgIxQIubHqU4EyOOrxmE9r
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

If btf_new() fails to parse mmap()-ed vmlinux BTF, btf__free() unmaps
the data, and then btf_parse_raw_mmap() unmaps the same range again.
In a process with threads, another thread can map memory at this
address between the two calls. The second munmap() then removes the
new mapping, and the other thread gets SIGSEGV when it uses it.

On failure, let only the caller unmap the data, as on a calloc()
failure in btf_new().

Fixes: 3c0421c93ce4 ("libbpf: Use mmap to parse vmlinux BTF from sysfs")
Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
The bug is in libbpf since v6.16 and needs a parse error of
/sys/kernel/btf/vmlinux. It is not urgent, so the target is bpf-next.

Testing:
- A harness that calls btf_parse_raw_mmap() on a bad BTF file shows two
  munmap() calls for the same range before the patch, and one after it
  (strace).
- A variant of the harness with a second thread, which maps and writes
  memory in a loop, gets SIGSEGV in less than 200 parses before the
  patch. After the patch, three runs of 20 seconds (more than 600000
  parses each) have no SIGSEGV.
- "./test_progs -t btf" passes in vng.

There is no selftest, because the bug is too narrow.

An AI agent (Metamate) found this bug in a review of another libbpf
series. The agent also wrote the patch and this text, and ran the tests
above.
---
 tools/lib/bpf/btf.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
index 189d0496db3b1..bd0c69eb0a500 100644
--- a/tools/lib/bpf/btf.c
+++ b/tools/lib/bpf/btf.c
@@ -1409,6 +1409,11 @@ static struct btf *btf_new(const void *data, __u32 size, struct btf *base_btf, b
 
 done:
 	if (err) {
+		/* the caller unmaps mmap()-ed data on error */
+		if (is_mmap) {
+			btf->raw_data = NULL;
+			btf->raw_data_is_mmap = false;
+		}
 		btf__free(btf);
 		return ERR_PTR(err);
 	}

---
base-commit: 28807e62a3406e8711b2ca7e5d89b2824bb463e5
change-id: 20261215-btf_mmap_munmap-5cc25eb64092

Best regards,
--  
Mykyta Yatsenko <yatsenko@meta.com>

