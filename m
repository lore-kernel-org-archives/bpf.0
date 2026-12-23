Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045611;
	b=CcaiwHly158liVSdEb7IBSTYi+kFpCk01Zx8k9tVCA5SdTff4870w4rhQ7kq+kEtxd3V
	 PoYibUmsYZYEYhL7NxJ5E97olykOYJcF/NmHWvN+K2st6oeHFhQB6OV9KvEER7y0URUl5
	 SAns3+52mdrxRNbV9Wl5qE7Xdc/kPEpF2/ijMDfOUSF02LJOmCqDZUPoI8pZbiJPcxkVo
	 X5LbM8CbBRXpBl3cHGFXSizpTMxqLScTmgtNjVwQKrgRpKRAq+jLoCP0MWaOh/w3eJ413
	 PS4H3tum1i1eT1+tmOO0nA+O0JdkU/5i8zHFcsU4KHXTaDVGSalxtUeUbOo3fX6s65g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SS/k4LKCPbaiofYrNS6oBfULv2HvQl1xiMSnQ0Bq8TQ=;
	b=oGBmugLaMtMaYkgrX/0MaZXvyS9CT5vu8jXDSK3uJRmPFEd/8WlmvVaro9Gh1EnRynYx
	 MmQ1J7GTOlST8wh2+FY17V2TDkW5JyPxHG/VDA8DH3zF6SXgjIS/o9VarFiz5q/Xm6n21
	 FGmT8TwJviQAIDV49DSrhEdPwuTCyHEqnxYdkV7QeIjXf5+hK+MrgCFc8iEw0OM/8DY/L
	 MmaHPNg9mGt+8z3gAhcbTcB7MVjEOsu3qL9lrXzjPkaRWrD5ToGgSNiVbu611ksMtfbrn
	 O4YG91d6kfJtx1Gy4fe5P4Lr3OYBY4KagM4IPUZYvjX0SMgD0xJuaxre9dOLHUywTrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9ZgQIM6;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831D6606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 17:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 831D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9ZgQIM6
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f71d900664so17895425ad.0
        for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 09:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045611; x=1798650411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SS/k4LKCPbaiofYrNS6oBfULv2HvQl1xiMSnQ0Bq8TQ=;
        b=X9ZgQIM6rh/nSPr61ikvaVQ7GtJg4zAy02s7snQiaf4YKGEJ27n25c7Wt8hGUZ1ry2
         OEuw4RC7qV4K8N2Cg0hQNsyOq+t1TpEifc89CbFUZaR2Y9EGUP8A9gP86WjeYytYbMyA
         JuC4GyUgd5b9pHuSBg/I1Idg8j3EEWdVphYdNTwpnU5NPNsK3XFHfAzJL/5yOQ2W+8i3
         1Q2yqQJsXr/ua0j/v1GtEZ2Y1iFzuQ1E4dkcBWb1TRTJjGrYEXejbfM5eTlnSayP/U4E
         fOREc22DGvsXrO2T36U3JdAClu1nR0pbCsPp8V1dJ4iBDwYXrsLt8BmqOdWQNYN8v8l7
         F4YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045611; x=1798650411;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SS/k4LKCPbaiofYrNS6oBfULv2HvQl1xiMSnQ0Bq8TQ=;
        b=FxSDmFR5ow/ItYuvnR7sW4nGh2Qdog90wAN9CO/0rzoqgTLQXIHdru6nwWwdHaYs5S
         sW5CyFmpYVPZk7+rKGV0lp9kALoqEyW+1AHQfprKS4n4jHn3B3WRR3QLddxaH2RsMKNC
         ma+rzPhm04RzHncSfyHurwUmjvQuWcCTBKm28IYsW13HEI/GmeO//G4q1es9jMmCRpfM
         j6OewrSFrLm06iEGsCM+lUl3SkFS3TziGL8V81eienM3TQDynHMqL5pd+kcOMkE53Znd
         KgxjnqbZMoYh3TLrKf4AHB9is1Cmvj82zA75Gllgt5EZgn9ndv22xpQLMSwdk2NUllXk
         KdJQ==
X-Gm-Message-State: AB4q+uEcc1oilFUu7v6nEwbZZraxmvwC/a2rzAa5nGIPrVO+FPeapfSB
	lmpv+OupNtlyMSQkAQYafbYIUbK292QpoEm372TSpiczsTpz4oGIfuwcEEtHGw==
X-Gm-Gg: AZFdTZesfWoCInuu1Bl+DxZwG7pf6OFmFtXPFLCpYTs8qu6Q9ZrLgQpg3/C4RzJ+c6o
	00dESJSsIT71H3U6iSVdenlg3cfQRRmiA6Jie4Bt803OMxg8wBoVzgVB34CpdrqCcy3Sr38F5Iz
	fx3DudigJ+zoL8pQAVQRRf1ppL8MiX12LAqlTTSV3IpWryncFk00+5sm/dtf2eTf60epeiSCYt/
	ATLhJJjfd+ySrvKQuAeySWzv1f7o0MLzwcce4GA3mTySGDItuBj3vclK77NdliG+zDgC/ZImpEX
	bpPl/1s1Y7HHyG07OqpBdzn7mpsAZQixXgJCp9AhRioInTSSpMs+bkWOMl2gl9qGB2XpcURveQ/
	7X7QMkki9TmIJ0bpG3yxXaSkxsBGiO7POae6FFVp2w8cXIF7yW0Q9sQhDqzsUNKYHBVc/yKjy1G
	F4bx1NUIFg8Of2pPiFOhzIgF1iVQzGgI5T/tfYQFoLQBxY+NZds01bNF80fRMfTzUmcyXpZf4Vd
	/B+U8p0qkmbmLomrYEj8josLeQ/lnkWpOLhMD6JQ3hFbXjEK49nzmBX3E/IPwp4eLWky5mm3Lys
	ECf2yWdNfIbGsWc5nco8n5gXVOvyIq3uj12z0BANpanzvOrGuhCPLttPp8c5Odu/U0sY0aHRmEt
	18Ww+9ZYJgcU35sfAppa1bne7vc4jYMFBnF3NdhoZjkL2s5uxnRs+cI5TslSEusiVXdjtBqmehY
	mmRld8Fst+vQNDlhFWxtQ=
X-Received: by 2002:a17:903:181:b0:2f5:319:a2e5 with SMTP id d9443c01a7336-2f77239a9afmr58909595ad.62.1798045610593;
        Wed, 23 Dec 2026 09:06:50 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm94998665ad.1.2026.12.23.09.06.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:06:50 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	leitao@debian.org
Subject: [PATCH bpf] bpf: Fix deadlock in bpf_getsockopt() with hardened usercopy
Date: Wed, 23 Dec 2026 17:06:48 +0000
Message-ID: <20261223170648.1178799-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.1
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

From: Alexei Starovoitov <ast@kernel.org>

bpf_getsockopt() can run in softirq. Since the conversion to sockopt_t
do_ip_getsockopt() and do_ipv6_getsockopt() return the value with
copy_to_iter(). Unlike copy_to_sockptr(), it does the
CONFIG_HARDENED_USERCOPY check even when it copies to a kernel buffer.

In softirq the value is on the vmapped IRQ stack, so the check calls
find_vmap_area(). Its lock is not softirq safe. The cpu deadlocks when the
interrupted task holds that lock:

  inconsistent {SOFTIRQ-ON-W} -> {IN-SOFTIRQ-W} usage.
  (&vn->busy.lock){+.?.}-{3:3}, at: find_vmap_area_lock
   find_vmap_area
   __check_object_size
   do_ip_getsockopt
   sol_ip_sockopt
   __bpf_getsockopt

The check skips find_vmap_area() when page faults are disabled, see
commit d319f344561d ("mm: Fix copy_from_user_nofault()."). Disable them in
__bpf_getsockopt(), which never accesses user memory. Breno's pending
conversion of SOL_TCP does the same for TCP only. Do it for all levels.

Fixes: 67582bdf5349 ("ipv4: convert do_ip_getsockopt() to sockopt_t")
Fixes: 52f243f4ff04 ("ipv6: convert do_ipv6_getsockopt() to sockopt_t")
Closes: https://lore.kernel.org/bpf/179476205975.2199510.5756511034430735330@kernel.org/
Link: https://lore.kernel.org/bpf/20261112-getsockopt_phase7-v1-2-1eb759dd0929@debian.org/
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 net/core/filter.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index a89c777a3da6..3fc75e5e14ac 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -5877,6 +5877,12 @@ static int __bpf_getsockopt(struct sock *sk, int level, int optname,
 		goto done;
 	}
 
+	/*
+	 * This can run in softirq. Disable page faults, so that the usercopy
+	 * check in copy_to_iter() skips find_vmap_area(). Its lock is not
+	 * softirq safe.
+	 */
+	pagefault_disable();
 	if (level == SOL_SOCKET)
 		err = sol_socket_sockopt(sk, optname, optval, &optlen, true);
 	else if (IS_ENABLED(CONFIG_INET) && level == SOL_TCP)
@@ -5887,6 +5893,7 @@ static int __bpf_getsockopt(struct sock *sk, int level, int optname,
 		err = sol_ipv6_sockopt(sk, optname, optval, &optlen, true);
 	else
 		err = -EINVAL;
+	pagefault_enable();
 
 done:
 	if (err)

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
