Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069668;
	b=5J3B6ZONHvAgwG+PDbzlKNPdFv1eevZ0bR5QgIoVv1FsXDhGQtMW7Z5c78baLW2ccRLv
	 hrUvljrLNXr3KnUxwJS4t2c/t39vzIsjv9dEpgYnByW64f0R5+56DCcnep2mBW7LrfHJ7
	 pRIwI0i3i+5Qe0uOXwxtGsLDDF9hTPeJJzg1C0h1hBO1HOmmMsRWUQVjzTIFxRHvEzPG/
	 GF3asjnLykg+32oxJnlUKsw2RPxH0GX79/TaqHsPMo8xhplX2yQMJc3VWAqY38lOxmmkx
	 4cddYyr3ND0/SDP1bDQnVDB/G8TJCOr+aQMZyYH3b5DrRWB0CgPvRHhAoQvzG494O0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hz5ho52OYP2OFEIH2kXEsyrfB3bkWjSyNBLwRTdqh7s=;
	b=Wzd2+X0nPXgTODMYqvDugf0Kbz8cYNnUFwhnCQwO2Xcn1HGjA11lG75KTbVOOGmcSxrt
	 0ydJ8+JLDRSAB1imVF2edQ+3uL2ohfpqAUsxqfUj8VNNYvGScx1CZJ8fLD6N/IWQOkhsN
	 fCkyLye+f0Z9cqoTokyZF63DfLlXtjhMSaEjW0aKiej2sZNSKyjWuoIRc/CjLXIU5tIcU
	 0jhxauN/uaR6E14DXrYV4C3bRlnl5gIqqO6bA1sSibBGSa+KFUHvmxviDoxwARTkevSsF
	 DbawGRe0+k2jLZrRMIOkgQLaMrUPKfvYoY1+e9BiLqKc68AxwxfAP6WMBFJQSRP6BxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4bOy0th;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B4D606A327
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96B4D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4bOy0th
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so91213765e9.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 12:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069666; x=1796674466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hz5ho52OYP2OFEIH2kXEsyrfB3bkWjSyNBLwRTdqh7s=;
        b=G4bOy0thkORBvCcrPDx9C4hF67g6Wt1xBkVv35RPlpippGwRvrY0Xi4715LVccWtMA
         9Ch154qzulUYyRY9ErDPWg7qwm2jHkc0wgQyEbxpWjQ9t+jFG7I5YdiMUOOItMt6G85R
         rPy7HMrVBfvwjDQRC564f8b0DmK/WxglVwKpzTKE9X/ToA7byuA6iOHvaUzNBLWFLAHS
         s9+Pbn958nIicEXtmkYoldtADVvZ3+U07NB3J8lhUH5lILXFWCUkWQI73vWNt1/ucM/V
         seQu+9XmPPIPpKhMOizSSyUQ58A+zpztXxpzhtWtlKtCoiw+d+ZhPhyeu1MDVbC2Q/6t
         4R+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069666; x=1796674466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hz5ho52OYP2OFEIH2kXEsyrfB3bkWjSyNBLwRTdqh7s=;
        b=hbZe0/MgC7lTAs8RnVzTKH53RMin4s4UI+7iqYmbKo4pkKqJgH4sOkkM5uOjOGZKWr
         kext3+vltHp3LShNckqoa5dP36k8LSYfxrpo6QGAjRU0rCzrVYheRoMlppQXRG9MRA/L
         qYxK7NLjfY/QDerjSjajECCsWEXTeInijzYr6YATNHYWx44PfbDrjYoic4gQKaM5rFFi
         qNOG+510Akwy0YgasbpJTxhe4Llbb52zAENcDU1BtGFK0TzOfiX9myiPrMOXyQHxRtF4
         /2lJQvq33BESX2ukoYPN04bpwoYjA9glUxXIMUhqIlIG/S+CYRGK5APC5w8DE784E7Hr
         4ZXg==
X-Gm-Message-State: APuU4Z+iQbdXbLtnKYN0zMYOjyKvuwZumYIqH/yuep6Rhx+2qfIkALms
	NdrLFEkU1UYZlJpk1Ifv12o6jtKZxe+WwlNUZzvnsq6H/EpJ/RdwIFLeOLOfUS0Imr5C7Q==
X-Gm-Gg: AZFdTZdQ3wdWoRSw7RuCDusemMTwPa1CL+IwrZfYw9+9K0JqG2TaPSB+SWCPk3KNM6D
	aU5KWgGnxSR50vY6mVhxZZT3YcRcA2li+xUbAu4eW32x1coRQKO1yN+KglDDdBhHMtv4YpMmA39
	8JrzHKmUfhty7j73NqWvsA9VhzoSV6oUfwGknZg2HMwONhFiPVzyxfRfIrGx/QC/K+XLXSS+y6f
	PxMrFFYRBC8cr1Z5B9s/0+Eg4SAzN1JvzRfX/Pf+z3p1Lj/FMvc6rDT2SftWnD5AVn6/puDOQ7L
	NfUP+NkVswRMiwOK+MEUnW5e3zGhDIoVHlkSmHaYVszol/jJtGwtEt2ymUIG4C3t9ymRErdIWIz
	oj1Klb2l4b6OY4IAsL7WMJ+ChumvtSUECMNMZy010qXBuRcfiRFqJsoFJXH23HHBrPe8nI4v5JV
	T21+HhFoOsbnhncKyDuOoVMb3hq/5NwaG0+kZnil0CpGcVPibBQynQ9MW50YX/VqifAHJk/rK82
	dRrRGhBzXeDRdB8kH1HQI+7G2j1HoWSD4ULXBDTOnEJ6LfZjUANO6+UfwAw4ioFSjP981cctTfI
	05J3leOVFlIGEtgIgaAgm/wfiDLfI+zMkBpzojLJB6djLsG9FxvsnaSGJn/L7037YlYmkrmQc/j
	Feg==
X-Received: by 2002:a05:600c:64c6:b0:4bb:6a75:d04f with SMTP id 5b1f17b1804b1-4bb88807d96mr663760035e9.8.1796069665964;
        Mon, 30 Nov 2026 12:14:25 -0800 (PST)
Received: from mtardy-friendly-lvh-runner.europe-west1-c.c.cilium-dev.internal ([2600:1900:4010:1a8::])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm56580425e9.7.2026.11.30.12.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:14:25 -0800 (PST)
From: Mahe Tardy <mahe.tardy@gmail.com>
To: bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	linux-kernel@vger.kernel.org,
	John Fastabend <john.fastabend@gmail.com>,
	Mahe Tardy <mahe.tardy@gmail.com>
Subject: [PATCH bpf-next v2 1/3] bpf: reuse local storage map link and unlink helpers
Date: Mon, 30 Nov 2026 20:14:02 +0000
Message-ID: <20261130201404.80321-2-mahe.tardy@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130201404.80321-1-mahe.tardy@gmail.com>
References: <20261130201404.80321-1-mahe.tardy@gmail.com>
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

Route map-side insertions and removals through the existing _nolock
helpers. The following commit will use the bpf map elem counters helpers
from the _nolock functions to estimate the memory usage more accurately.

Signed-off-by: Mahe Tardy <mahe.tardy@gmail.com>
---
 kernel/bpf/bpf_local_storage.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/kernel/bpf/bpf_local_storage.c b/kernel/bpf/bpf_local_storage.c
index b12fcec47ffa..e470447d6218 100644
--- a/kernel/bpf/bpf_local_storage.c
+++ b/kernel/bpf/bpf_local_storage.c
@@ -240,6 +240,11 @@ void bpf_selem_link_storage_nolock(struct bpf_local_storage *local_storage,
 	hlist_add_head_rcu(&selem->snode, &local_storage->list);
 }

+static void bpf_selem_unlink_map_nolock(struct bpf_local_storage_elem *selem)
+{
+	hlist_del_init_rcu(&selem->map_node);
+}
+
 /* Must be called with the owning local_storage->lock held. */
 static int bpf_selem_unlink_map(struct bpf_local_storage_elem *selem)
 {
@@ -258,15 +263,16 @@ static int bpf_selem_unlink_map(struct bpf_local_storage_elem *selem)
 	if (err)
 		return err;

-	hlist_del_init_rcu(&selem->map_node);
+	bpf_selem_unlink_map_nolock(selem);
 	raw_res_spin_unlock(&b->lock);

 	return 0;
 }

-static void bpf_selem_unlink_map_nolock(struct bpf_local_storage_elem *selem)
+static void bpf_selem_link_map_nolock(struct bpf_local_storage_map_bucket *b,
+				      struct bpf_local_storage_elem *selem)
 {
-	hlist_del_init_rcu(&selem->map_node);
+	hlist_add_head_rcu(&selem->map_node, &b->list);
 }

 int bpf_selem_link_map(struct bpf_local_storage_map *smap,
@@ -283,18 +289,12 @@ int bpf_selem_link_map(struct bpf_local_storage_map *smap,
 	if (err)
 		return err;

-	hlist_add_head_rcu(&selem->map_node, &b->list);
+	bpf_selem_link_map_nolock(b, selem);
 	raw_res_spin_unlock_irqrestore(&b->lock, flags);

 	return 0;
 }

-static void bpf_selem_link_map_nolock(struct bpf_local_storage_map_bucket *b,
-				      struct bpf_local_storage_elem *selem)
-{
-	hlist_add_head_rcu(&selem->map_node, &b->list);
-}
-
 /*
  * Unlink an selem from map and local storage with lock held.
  * This is the common path used by local storages to delete an selem.
@@ -377,7 +377,7 @@ static void bpf_selem_unlink_nofail(struct bpf_local_storage_elem *selem,
 			 * is sleepable: see below.
 			 */
 			if (likely(selem_linked_to_map(selem))) {
-				hlist_del_init_rcu(&selem->map_node);
+				bpf_selem_unlink_map_nolock(selem);
 				if (sleepable_users)
 					keep_fields = true;
 				else
--
2.43.0

