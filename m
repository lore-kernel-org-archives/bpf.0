Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005713;
	b=4EQBMeH8r3ZebMEG/nai7B04RNCpSRFlUq2Q6qWbHr+3OYKNgDnP4HXg8JwZgGti4sfL
	 d/KkN/PUYMhGEwaGMoiYReZAJg0YxvSj9BNz4tQAlFJXHX+2OcI1EWLNL6Hd5GbTTWT1R
	 kpBucOL2QZEx5RdZAciuM7m3Q9r5MoU5PhmHDm/I3Cvu1dtXiCBMz/L7wicTEkyhXylby
	 T5ZxTM3pCArlomXiB2aOx3V5YG54MDFKdSZdWuHQjxpM4ICtHyvdNr2USqhGVhe4r2od6
	 LOpurWhxrpXNT/uMxg3sInRwKVNvXIG1psNkEWYR4mOOFBe9Xh0c4wlJ41+FXs03WiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=qEREo8LxLOuf6YyWPmTzDB+IZElXYROnyMs57bKkKZI=;
	b=3TvPs4jkFOMcbeQtBnDLj5JtUKCfvU1yHQyUeHs5bCgU8UkHUfKb95zYm/hZl8QOBVoi
	 ExQzWfKBs1L4RpysoItZPNtvFTaUPiydQbWQNLo92hGx2hYzZeZzUyMofggkCjJw99mP1
	 TVN3P+O7DZ6zgjDMvMgboqYPhLjPIVQqw0A8iUk4YBSj75ZHFv/LhukXQOAFq1lGGa+qt
	 rP7RglNH2N4GIFwrJ36HF7CopuxXEA1VmE6YWfqevulN9Knrjh7NVwuu99AuB107OYASF
	 xPfX0bMEPAwIYNCb6G4xkt1ubwUBckBVuriiIeon3ltVzI2CVkuUqAyM0aCXGSVz6gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8O0VDis;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EFD606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 06:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08EFD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8O0VDis
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f1c50656d8so515825e0c.2
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 22:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005712; x=1798610512; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qEREo8LxLOuf6YyWPmTzDB+IZElXYROnyMs57bKkKZI=;
        b=j8O0VDisfWpHsKoA930zlKJGpowZQjXRFilbCgxqc72hiYSSYis+WXnw1YPYl92sVA
         BhS41HvWV3R/BkM+mzNT37cpRALcoghz1mR8CaoVMou1xyB643Nkuh8bzAOHkEwX4rUB
         5JChBfh8ltNpD226vVBDKMz2+LweJg2gLmW9kHvlo3fsyfgJfO/oAh+QPAav4Dttf+2P
         Rwkmmw2LfudtUdpCxD/k2MqKISGq4txom+CWUEWcK9HdI8YPWk+PuQl3/RFmqxBNAi/v
         F7VHwJfZs/iaRA+2RNBepNmVT9DRTjDtBfHTxDBk1UeCv7/RlfrtrQI0XD/MwCOSUb7q
         IftQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005712; x=1798610512;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qEREo8LxLOuf6YyWPmTzDB+IZElXYROnyMs57bKkKZI=;
        b=VCEGTBCrvBtUAEmzrihoItqSva/v6mWQSNogRWBx28fKzcqKU3KOWIO55tEWUss07Q
         KfUfHtVFXOnd1paeC526HfNAl0PFXvv3eD6YdE0bHzHeHlUVfpNN9558YfPkrrkuVaXx
         Ve5OLg+uWV6b47U/3ce78pMBa/GZv0pym/AihZHCGcWJPjIo/ZgpA2kBJ6Akf/rWxcZR
         c7ou0GiMOPbFnCAIVzboW1CqCtNEM0vBh9wTh9jPA5Nf5MDifY7OqV/nrluvqjIs2XeR
         GQinZLHESyoJfPGHB6NKa9NGj3j26an8FhOhrY+vBF4Z6NhuulyLNe8f8zQhoC80wLLu
         BQDw==
X-Forwarded-Encrypted: i=1; AL+hErHhU4DHfD2snNb74KHoS5HZrH3gUv2i7DkEzy3JGYl9iOJHgeqMXTne7hQ6myZoKiAT0Co=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvtsWzC5CcmrkvZOnbciZP/1X5LqIjI8gkRQvN5JYTOugeyBMX
	hu5cZFsieCCM+HvaadORRNlGQIs3t4BcXmh0ChCbK7DsUCAYiyUV6CMn
X-Gm-Gg: AZFdTZfGzdwPM9eUIJBqLjOEcT6cAn1VWzoOrbF6D8R9Gvy3nHS1QW86oLw5UKBD5Y+
	qi0iVX7pb8ITto4aoaZeToXw8EzlZ1taKFgfLdAx192rhSTZPcbsz1mglqZ6tfhUg7x6rWULkRd
	EexUfNvTxRIIV1tEhHWoOfV5MtxjVqhOlbEaoGFk2LGzoUPtN9X4Pzmw6SgZiF3A3jwnJwe2uyX
	Ta9mxbn+qhs13yrCCMisJqff40FYSeR5ecpLf4MM7RS+dYZOvapWxPBi5Jpfk+t5eHG3ruC4cUS
	uN4lOZTOPv3I6yPzcPnWi6QlJ0AM12IqRPcg5npgDA6enwnFRg5MGpQA+vaZn6UlbwpefI2TfaJ
	O8ZHaeq9pG7Ev92BwfsLV1zVasVDOGPj4OhvBwK+gtzdzSxCbEwMCnQN4B1KhrXUD8KthLIIOWI
	YTBnRfKWsMPcJM81x3sxUsiST1GoEccjiPnd5KFO0kijeoSc9U0Y/tP2PNqcY/oPUc2g++8fI/d
	Z+Tgfzc9ZSTQFiQ+SlhvDzwOKZUaLDXT/taW/KWsNbLhHOEGc2TgkRZXHHtb/mM5Y/w3ar+HQAA
	my5LZB1FWAvGmaD63HaTplbJ/VV8aAD5yLrNFOW2zul7arEZ9V5j7v5ihUyF0PEldU1wDBS9dzB
	iUFyR89yxkvJWDFwxnWU4/oRe3vXbTuHYvXnVk+LK7uBIUMHcWr7+lj0Ed1YGPW0U0DEAdSwPRh
	YPIKMVlHN5F490G780b4M=
X-Received: by 2002:a05:6122:469c:b0:5f0:4e65:6b14 with SMTP id 71dfb90a1353d-5f1f4bc2385mr1423097e0c.5.1798005711763;
        Tue, 22 Dec 2026 22:01:51 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d902913esm3675358e0c.10.2026.12.22.22.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:01:50 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 22:01:48 -0800
Message-Id: <DNRVTVJ1Y4WB.1ZPSVPHBDI7Y4@gmail.com>
Cc: "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Puranjay Mohan"
 <puranjay@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Hengqi Chen" <hengqi.chen@gmail.com>, "WANG
 Xuerui" <kernel@xen0n.name>, "Shuah Khan" <shuah@kernel.org>,
 <bpf@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <loongarch@lists.linux.dev>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2 0/3] bpf: Fix bpf_strrchr() char handling and
 RV64/LoongArch64 narrow unsigned kfunc args
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Li Ruijian" <li.richking@gmail.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>, "Pu Lehui"
 <pulehui@huawei.com>, "Tiezhu Yang" <yangtiezhu@loongson.cn>, "Huacai Chen"
 <chenhuacai@kernel.org>
In-Reply-To: <20261223054712.3047320-1-li.richking@gmail.com>
References: <20261223054712.3047320-1-li.richking@gmail.com>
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

On Tue, Dec 22, 2026 at 09:47 PM Li Ruijian <li.richking@gmail.com> wrote:
> Fix the RV64 and LoongArch64 BPF JITs first (patches 1 and 2) so narrow
> unsigned kfunc arguments are properly zero-extended, then switch
> bpf_strrchr() to char and enable the high-bit selftest (patch 3).

No need to change the JITs for this.
llvm already zero-extends u8 and u16 args in the prog.
The problem is plain char. It's signed in the prog and unsigned
in the kernel. A kfunc shouldn't take it by value.

strchr(), strnchr(), strchrnul() and strrchr() in lib/string.c
take int and compare with (char)c. Do the same in the kfuncs.
Drop patches 1 and 2. Keep the selftest.


diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index b35b37ca09f0..c0efe1cf3e0d 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -4142,7 +4142,7 @@ __bpf_kfunc int bpf_strncasecmp(const char *s1__ign, const char *s2__ign, size_t
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, char c)
+__bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, int c)
 {
 	char sc;
 	int i;
@@ -4153,7 +4153,7 @@ __bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, char c)
 	guard(pagefault)();
 	for (i = 0; i < count && i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == c)
+		if (sc == (char)c)
 			return i;
 		if (sc == '\0')
 			return -ENOENT;
@@ -4179,7 +4179,7 @@ err_out:
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strchr(const char *s__ign, char c)
+__bpf_kfunc int bpf_strchr(const char *s__ign, int c)
 {
 	return bpf_strnchr(s__ign, XATTR_SIZE_MAX, c);
 }
@@ -4196,7 +4196,7 @@ __bpf_kfunc int bpf_strchr(const char *s__ign, char c)
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strchrnul(const char *s__ign, char c)
+__bpf_kfunc int bpf_strchrnul(const char *s__ign, int c)
 {
 	char sc;
 	int i;
@@ -4207,7 +4207,7 @@ __bpf_kfunc int bpf_strchrnul(const char *s__ign, char c)
 	guard(pagefault)();
 	for (i = 0; i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == '\0' || sc == c)
+		if (sc == '\0' || sc == (char)c)
 			return i;
 		s__ign++;
 	}
@@ -4239,7 +4239,7 @@ __bpf_kfunc int bpf_strrchr(const char *s__ign, int c)
 	guard(pagefault)();
 	for (i = 0; i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == c)
+		if (sc == (char)c)
 			last = i;
 		if (sc == '\0')
 			return last;

pw-bot: cr
