Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554923;
	b=NwknhJARgGOaOZWlKdJ947oVTkhrxetZodpKAl49ikIw7yXk8EhSyXB+M0ZAueb41xvb
	 xfruiZ58SkINdA9n5Xu59BIwEl/TPeSy8+uBVX+QiVcaLezk2orl8CLZ+uFc9BED84uKt
	 lw53LmFhlctHQSctaIpK4LDl3p1Z6aiBkQhLeeHxL7d/s26ewZn8Arcpey7NbKDPWciA1
	 USs9dYOAXAbsOVYdjjy1xrLqagfPia5jbVsmTJmtOEjJZpTW3Xw0Z7YbDTwTBA/kBgMPD
	 DDl+26d/kiWZURevPz38oDeEK6zIWen+Wg/4KKhYso6NznZJEqH+LLZ5hhnqwTdR2WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RUra1P6ubzNNIHmmwFnYfJzGmsJVog+gwdAmR0i+RNo=;
	b=md5GfynEOcDoW4A8hLQR0Qpdg3JQf2fBIUz+epKWIxlFoNTEunLJRg/tBSHUwruuPUhc
	 pMpd0yRE2K2VOGQjVHTBlhKccDNEfcLnnLsy23lgH+MzOKAbEbNEUwC7kYYLp4G7O+dP5
	 pCEfTtAEEqNYzSsITe8Ri8TqSlqE5RtcCY8RrIpnvgQWau20ecGwMb3etMzJZ9qe+aDo+
	 cV5DgU/HGc6EuV3XQnmsO5P0Y3S4Ub3lH4pKKd4ClYzNTAa5Y0NpyK9VCkzfOyKjMzFNT
	 44jZYS7zv3MxxFv8LrMIMBcyFE9LK5q7oTB32LdZe6TLot3guH4OuNtBPLmYQ6LHBlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TIZWsgsB;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1600D606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1600D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TIZWsgsB
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so2875179f8f.1
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 06:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554921; x=1799159721; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RUra1P6ubzNNIHmmwFnYfJzGmsJVog+gwdAmR0i+RNo=;
        b=TIZWsgsBpRNtyIMqimoOrTwRTK+yvxM26AIGXqFhRdIJa4NJD2bXvKEvyWNEe1DRLh
         n9PzGvHRAsBqdVI6m+3D+1t+dbL+8yf7Yw0k5AGijVpA662KM3IDqlQkU1/KTEWUtCmI
         tO3HzeA4HHiU2ZBSkKzQ1ikCspVpTemwBNJJJeMWneXVgMkAnNQ3c8NFUE2fWq/7gHAh
         4v4dQWMF1HttaE6KPlPlJs2PsMnh+kA5ibkQgNvVdSPn8LK+e1jrlfrXvEv0pX6U2az5
         4DYkUZOiS+8vuDgvWb8rG7kWLIHHMHTQE78YSaIqt9v4UQDaihFa9ZQbfoMyenUAgx6U
         V4QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554921; x=1799159721;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RUra1P6ubzNNIHmmwFnYfJzGmsJVog+gwdAmR0i+RNo=;
        b=aXsDNQz6NMe4G09JMlpDV5lSLb+kC5IxZ3vIwfTApx4ygsrlMwEK4uYUdsUhPi4Ede
         yXIh+XNrGM48hYpvUJhjWFFGj6X3LYJwZfXTfU3C4d8jSKtCgh9x2AJCqQQ2x0MQ7xc/
         sC5ZM9ZplrV1ybugRfqFC1yYNi95aN0Ce5Mhpg5kuxRYpPXzuaEqF7HIHbU5yj++mOiP
         Fm4iKphhiADZZDr38in5PTYEIW1oqhlt3Z8qyD6AMamkGzPUHzN1KLJfF1irFL9U1NFz
         D/xDf5Ncvk7HYbQIe2QdVAuXfJ7UsyrHWFmIgXYZIrUFaTOazljsqAI+EF6g1+Jl7/h7
         FCDQ==
X-Forwarded-Encrypted: i=1; AL+hErHJQnBz06yXe5jO4zFODvmePOrXENkf7pzZVLsfj5WuvfKFXovQLyN8hKiGEHnTxOae3OE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsYHIJwoh623dRFUpzVk0w/3MzKeaRp8NT3OooRWe2S/RMwriG
	8dW/fL1ZwUkmP4asmJXTLvjuthpIEuG7I/5jFGMtMuDhBmD+i8GUFBp6
X-Gm-Gg: AZFdTZe278fmzgrivBvW+Zb+99SYZX9TkOcr5I+ITcWa8LCGSOF5//ao/rJpZUObWZ7
	xDHx87qO/A/Ihi7rShFXG7VQ3AvGF8h6PZhd8AvgWfwO05o4UN8J3NfqridB+vc304qr803zlu2
	NtNUy/gWVi9CpjIrUGZEcqdtDEAQgXhnW3voPrnrnjvk2WADhM/+BE2ZEgx7VOrTXwQYrs4Z/eu
	HAXym35xUBYLfM7p3Ua1LXycYiSZMDkGoKddmQ4rGdRZPGyktvyWYDrjt//Wx2oYqDVVX9i1emA
	8RFp11rjgaXhbida4/ngyrlGTld3Si5v5WigqGC/mmYsexkUSgQbGw9g2L7xO8FUSo97ywwoI9g
	CqcicaVlF8g3kaL78LQrgNotZSyfat7WkB8U1SuJ4z1gvCmPB2RjI2evNSLNtsWrWtqKPmNWFv8
	p+cm7h0kcpd03vuvrMtZKkjUWdX45sR2VQOc928gRapquA400zWNFugAinzuYf7cLASFDCKrOjR
	UbAq4Tv1YxpfAFGJoLsic4K1XJxHWFXFswWBLwhg+LBU4yRMfFUBwigWng2j5VwovEIf83Ic7GG
	B6mR3/DtmcHwTyVvogNCeQymBBjllXk4kDCkivV/twqLsFieWI+hyU9tc13RBUQLcA==
X-Received: by 2002:a5d:588d:0:b0:4ef:c756:a418 with SMTP id ffacd0b85a97d-4effe8ba4a6mr35979086f8f.19.1798554921059;
        Tue, 29 Dec 2026 06:35:21 -0800 (PST)
Received: from krava ([2a00:102a:507c:534c:d59f:218a:14dd:74c4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm58432367f8f.6.2026.12.29.06.35.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:35:20 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Tue, 29 Dec 2026 15:35:14 +0100
To: Chris Down <chris@chrisdown.name>
Cc: Jiri Olsa <olsajiri@gmail.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>, bpf@vger.kernel.org,
	linux-mm@kvack.org, Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Federico Di Pierro <nierro92@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"kees@kernel.org" <kees@kernel.org>, Jann Horn <jannh@google.com>,
	adrian.ratiu@collabora.com
Subject: Re: [PATCHv3 bpf-next 2/8] bpf: Add user memory kfuncs
Message-ID: <azPFIhbC8IyWC43v@krava>
References: <20261105102343.311331-1-jolsa@kernel.org>
 <20261105102343.311331-3-jolsa@kernel.org>
 <af5933f4-4306-41d6-a5de-c78d1aedbf75@kernel.org>
 <ay_cEM8Cbzp4j1ZA@chrisdown.name>
 <azBGOkzK6Ekvuheh@krava>
 <azFFY6JPXG5F35PT@chrisdown.name>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azFFY6JPXG5F35PT@chrisdown.name>

On Sun, Dec 27, 2026 at 05:05:39PM +0000, Chris Down wrote:
> Hi Jiri,
> 
> Jiri Olsa writes:
> >could we add mprotect kfunc instead? both mmap and mprotect kfuncs
> >would reject PROT_WRITE and PROT_EXEC used together, bpf program
> >would map the page rw-, fill it and then change it to r-x
> 
> Hmm, if it takes any address then anyone can still fritter about with
> .text.
> 
> You could of course limit it to its own mappings like in your RFC, but
> changing them to r-x will fail if the process uses PR_SET_MDWE (eg.
> systemd's MemoryDenyWriteExecute=), whereas mapping them r-x from the start
> is fine.
> 
> >in both cases it's the same privileged user who decides what gets
> >executed, it either puts the bytes in the sealed file or loads the
> >program that writes them, I'm not sure what the file gives us on
> >top of that
> 
> I'm not too prescriptive on the exact interface, but for sure the code
> should be complete before it's mapped :-)

could we add kfunc which takes the data and maps read-only or
executable copy of it into the current process in one step:

  - data is copied to a new memfd file
  - file is sealed, so its content can't be changed
  - file is mapped privately with vm_mmap()

data is written through the file before it's mapped, so the
process never has writable view of it, there's no rwx mapping
and no rw- to r-x change, so it works with PR_SET_MDWE

it can't touch existing mappings

it uses memfd_alloc_file/memfd_add_seals, which so far only
memfd_luo uses, I'm not sure that's ok

wdyt?

thanks,
jirka


---
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 90c114d9bbb4..b07d5ac7f96f 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -34,6 +34,8 @@
 #include <linux/mm.h>
 #include <linux/mman.h>
 #include <linux/limits.h>
+#include <linux/memfd.h>
+#include <uapi/linux/memfd.h>
 
 #include "../../lib/kstrtox.h"
 
@@ -3894,6 +3896,46 @@ __bpf_kfunc unsigned long bpf_user_anon_mmap(unsigned long len, unsigned long pr
 	return vm_mmap(NULL, 0, len, prot, MAP_PRIVATE | MAP_ANONYMOUS, 0);
 }
 
+#define BPF_USER_DATA_SEALS	(F_SEAL_SEAL | F_SEAL_SHRINK | F_SEAL_GROW | \
+				 F_SEAL_WRITE | F_SEAL_EXEC)
+
+__bpf_kfunc unsigned long bpf_user_data_mmap(const void *data, u32 data__sz,
+					     unsigned long prot)
+{
+	unsigned long addr;
+	struct file *file;
+	loff_t pos = 0;
+	ssize_t ret;
+
+	if (!bpf_user_mm_ok())
+		return -EPERM;
+	if (!data__sz)
+		return -EINVAL;
+	if (prot != PROT_READ && prot != (PROT_READ | PROT_EXEC))
+		return -EINVAL;
+
+	file = memfd_alloc_file("bpf_user_data", MFD_ALLOW_SEALING | MFD_EXEC);
+	if (IS_ERR(file))
+		return PTR_ERR(file);
+
+	ret = kernel_write(file, data, data__sz, &pos);
+	if (ret != data__sz) {
+		addr = ret < 0 ? ret : -ENOSPC;
+		goto out;
+	}
+
+	ret = memfd_add_seals(file, BPF_USER_DATA_SEALS);
+	if (ret) {
+		addr = ret;
+		goto out;
+	}
+
+	addr = vm_mmap(file, 0, data__sz, prot, MAP_PRIVATE, 0);
+out:
+	fput(file);
+	return addr;
+}
+
 /**
  * bpf_user_munmap() - Unmap a range of addresses of the current process
  * @addr: Start of the range
@@ -5347,6 +5389,7 @@ static const struct btf_kfunc_id_set generic_kfunc_set = {
 BTF_KFUNCS_START(user_mem_btf_ids)
 BTF_ID_FLAGS(func, bpf_copy_to_user, KF_SLEEPABLE | KF_PERFMON)
 BTF_ID_FLAGS(func, bpf_user_anon_mmap, KF_SLEEPABLE | KF_PERFMON)
+BTF_ID_FLAGS(func, bpf_user_data_mmap, KF_SLEEPABLE | KF_PERFMON)
 BTF_ID_FLAGS(func, bpf_user_munmap, KF_SLEEPABLE | KF_PERFMON)
 BTF_KFUNCS_END(user_mem_btf_ids)
 
