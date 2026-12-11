Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952850;
	b=H4QeB/cQIQtVnzk95QqNsDFfPT4owndwwutmy0gZtQLNb2kWqqaj2GLURuhMeyemhDGp
	 NptwdNhsbPhYhZs6VQHS3GRitm1Hf27JUgz1RgJ9kNt1Yq0yE3mCFCer7BJoC8h2HGE+g
	 cUm8gGbVHDTf7dNjxOQPim1UsVGA4+Ym1aeR4Zg48f1RB49pJ4HasXZmsEdn2NH2W9ikn
	 Gdxjlq7a7xkQ0MU4Sd4SIpTMtrpOl/5Q+4mVF9IN2vdcqv3GxI+y1lNbZtCmdaCHqgv+h
	 dTO3C765u7P2juVXh7ZOkxF8NAwj8ILue8cqoVU9ulCFuvcH9kb0NVCLYU7cgpDzs0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ncciUP+58FF2Wjto1P5OO1c/gtwr3Cz41718bD3U2ds=;
	b=LgfFYrA0GjsahCtYSAhoGHwzIArlg46VE8FNGVWSS8i7LBQjj9cUF6xyb64Xh1nx6MJh
	 3OjCphpN2YVfvx4J/wuWrM0aw7mHJ7gb2bptHSsrZuRgU7vaNhcBknv4qhuHM+oal3QHG
	 Qi0A+s+Wfrt0XseaIqQXz2ihleQyATuqpH5OmCxK01SkLYATQ37CVhAd02omKqdzi4SXx
	 iXmp2Pfjlv7RPvneochVQ+Xpihn3u6pQHHD+kFMUMch5ZwbNI+WVuPfos/dFHoaBNGry+
	 MV+mxL5ON35/i6QKhKerWnjDJNFcEZhAr0gosuWuIMWsHAEN0D60vmzTnYPl6WL03vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GkKryLGp;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C74606A336
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 01:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C74606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GkKryLGp
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b56c696405so332129c88.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 17:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796952850; x=1797557650; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ncciUP+58FF2Wjto1P5OO1c/gtwr3Cz41718bD3U2ds=;
        b=GkKryLGplTHQXxnWIqS0E2ytBiXCGy+en3LjVR/NzREUbOFNukL1VJX2uKHYYOQm1i
         dNpsZLSkdp4lYkCtlK7EW9kqCS1FUbOmDkEZmz2tcO9GowHXDNqumNJLaZj14kRwzMu2
         HYuaZLBVuXs+sidF14g9819zVFAXstsbJMwpydYS3cqG2gchJw1zX8pz/kYP36JZBgP3
         sggCt4hI/67TRsk5O5nlGUZQ+t0LcM6qA7Tz1phE/wKXsH8sGLle2wlNpWMLeEMfJG9e
         2e3ALsNFRrkNafvrEpTY/TxjvheXxKvpFfuT2cCsPyWvBpsRJT+gkbxe4qt31iX8I4jy
         /K4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952850; x=1797557650;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncciUP+58FF2Wjto1P5OO1c/gtwr3Cz41718bD3U2ds=;
        b=Flh8qP38Isn5wsLp3j/j0Gmj7vQ+DCQjKmO/SO5m7AKl7iIzM7Pq4uu8hhhCocuZck
         CfehOnZmvNMRiSCtSY9tot0YNzVJOeRBuohZL9rhJdPQaeHw0+3svWmKM3GrXBZGWp80
         OvGma2k7LNXccUS00Q6k4dserVQsszDKvhvVe6sFmf9OE7SYmMoq8wVZphLW2xUiXDB2
         5fa+ZW/nBWjrwbPwhPFO2RZoD5r78Vlmzu5gowNpf2FKhOhh2Ur0m/YwV5NwkXnbmwmm
         v5ypYkEK8uvLi3j+VOxdqEAbyBRBXCXdvxeYS68mY5/j/F62zYLbquWyBahDCWjvcnk0
         1Hdg==
X-Forwarded-Encrypted: i=1; AL+hErF5FztAuRrxeZ60Wdb40c9wMid/5sHpHejF/dtx5VGa2TfrBIP/IAhGXtcBYFS4nICoBuE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtv3l0WByWYuPXtFrt0XCEal/1LY8DPKHKhAv9wyvvpiLJzCYg
	RhaH4RO98/83xiqat7u32CilPWpHXQjCFaYCm6qBNrwTB5v/cnzsssBkyWA9mg+MvUKN2amQzJQ
	qDoNCCQzCt88gTw==
X-Received: from dycqb9.prod.google.com ([2002:a05:7300:fe89:b0:386:b61f:b88e])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:4902:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-389e3680112mr970116eec.33.1796952849328;
 Thu, 10 Dec 2026 17:34:09 -0800 (PST)
Date: Thu, 10 Dec 2026 17:32:18 -0800
In-Reply-To: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211013215.2443888-16-wusamuel@google.com>
Subject: [PATCH v5 6/8] docs/procfs: Document KALLSYMS_QUERY_* ioctls on /proc/kallsyms
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Samuel Wu <wusamuel@google.com>, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-doc@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add kallsyms to the /proc file table, and a short section that refers to
the KALLSYMS_QUERY_* definitions in include/uapi/linux/fs.h.

Acked-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 Documentation/filesystems/proc.rst | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..442aae9ebd9e 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -761,6 +761,7 @@ files are there, and which are missing.
  ioports      I/O port usage
  irq 	      Masks for irq to cpu affinity			(2.4)(smp?)
  isapnp       ISA PnP (Plug&Play) Info				(2.4)
+ kallsyms     All kernel symbols (see text)
  kcore        Kernel core image (can be ELF or A.OUT(deprecated in 2.4))
  kmsg         Kernel messages
  ksyms        Kernel symbol table
@@ -1368,6 +1369,14 @@ Provides counts of softirq handlers serviced since boot time, for each CPU.
     HRTIMER:         0          0          0          0
 	RCU:      1678       1769       2178       2250
 
+kallsyms
+~~~~~~~~
+
+Lists the kernel symbols of vmlinux, loaded modules, and dynamic sources such
+as BPF JIT images. The ``KALLSYMS_QUERY_BY_NAME`` and ``KALLSYMS_QUERY_BY_ADDR``
+ioctls find one symbol by name or by address without parsing the text. See
+``include/uapi/linux/fs.h`` for their structs and errors.
+
 1.3 Networking info in /proc/net
 --------------------------------
 
-- 
2.56.1.987.g2ec0ab4260-goog

