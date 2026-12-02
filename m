Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170552;
	b=ifC1QS72oY+ov7be3mvTdYF8QsTZNxTMqzeRmHJLmCzejrbYNrKhr+ZgPNoI8138dyka
	 orK/07JfX5ydcuwWoJWEti25BI7levzwSdWvgSzHGXE/h6f+HAYLcfeyNhqY9jmaXKj6Y
	 oa/uZ+pLAKB3mp3JbxFHKQBopIT2OFtQmZLYajaL3nRIwLfJ1fIIZjUnvJev6h9YhRzhL
	 IXE8fYuiNEVSZYlEmMcFCl9o+I7MOABJL0DRstfyLKPllURofT8mVvvTZ2qtXLaDbX+Af
	 CqZFCPc3CuvkFyT+wMRIKdcVdx0xnbsFYUkvVZMXn7ZQd403QZkBXduYXIyE6cngAYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=edz+Do09U8abd451WrrGqkK9cEWm8Wuj8wEhZ+4u9zA=;
	b=vflMRC+OXh1vgFOpI2K1eqPrav+WGLOFdJabA7bttx9WESgDWg3zsj1mQMLa8md7nted
	 Gm93d6SNyNYZeRWuYfIM66QhiBC6xOQywI2Xeanm2Kib1jYy6lg1vKPCZX1OtCD7QFj60
	 c9TmP+Oa/DiSnInteSmRWoLY1QkKS71d9zNk5302dQTMQBtpAgKGvb6TM4irweyi++pJn
	 WcAwhNJl/KmY09C2SNgm33HN1SaJYY/9dAKlVboitiYiiyUblxwsIUQaA6eUPND68abP8
	 qnqTZslXYTXjztn8s97CDREHo1BA3l5ciDKouUdOcQmPVTMEByqejfQJu8i0tPNWk5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VVbrqLD0;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7020D606A320
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 00:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7020D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VVbrqLD0
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so13770099eec.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 16:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170552; x=1796775352; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edz+Do09U8abd451WrrGqkK9cEWm8Wuj8wEhZ+4u9zA=;
        b=VVbrqLD0MK9ru6SJei9kIDl8a1PF9FnSlCONofcGvNcWGMIYk9czeMRXKfaNYjNRAb
         2Y/PcB18Zs95QqfNcReBvwPNOQ4w0TNPGp+ROdwXtwCoUUAbs3AOgBUE6QxnYivM3f1+
         NoXAVb/XVRv8qK44e4iJCTEmXiuSl54sxdahEUTpL0FLF5sWitXoaTzG7I2TM7aYDyWn
         GpzWiIg0f0e8SYtag0NTgn6o4bwIcGVWvJE2yIDesi6JMpwkB6rcsXz4fea81KQAcm8/
         iukP5ASEsdilUoAKcEslotX9MKK3rRsafFZFk2iiLD+y8FRmEbDpv55v/OUmqihSubxZ
         H3Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170552; x=1796775352;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edz+Do09U8abd451WrrGqkK9cEWm8Wuj8wEhZ+4u9zA=;
        b=QIcop+rV6PCfC0mlZZNn7PlzO6+X3ThWbKZFgmw7MbF7ckpYR9lBKU56j9eFeWWh3r
         c3Q97T1GSr6/k4pmkYdwHbd9gwCNv3cIba0eELw5zuGF7aPG9VdQSTg8xUxzHnNfnwMC
         f0inmssmft/SEDS2Dn7DONetzAwC3IsJdJdCj+DTX/ujO2zgqsyYL+Qg+Og5CRQfnjr7
         HDjR/vyP9ktXfrbSDDgE+XcrWaanJFkUkFi1BpyU2y1RcsL62UpHJvv+psV+VVJwaovg
         LADrtrhT2/PJt4TJ11UuFpx+TZzly6I6nvI7T7dYcym34/XJXRiOPIYgAPgS1gwqa2cw
         yYFQ==
X-Forwarded-Encrypted: i=1; AL+hErFxWNYiMsEYYPE/xJUt8vJX+bIM9Ao9QhTLlD25IE30o39mGEkZCjJrFtoUpcBRrYJZ5ZA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3fwY9gJo6zxrWyY1k3AwH2biD4t34ZGDHLeRuSuPppsUxE+nT
	+c11+w4SYrRvmUfcvWqdfRYn+TR0om9Ae1TjBYJf4kP8evxWAPqiggxzhUNnKgH0nkIrYkIoB/o
	9FVtKS4jhKNL4fg==
X-Received: from dycnr5-n1.prod.google.com ([2002:a05:7300:e9c5:10b0:386:cb22:2e5e])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:8816:b0:385:5b47:8aad with SMTP id 5a478bee46e88-38570451daemr40037410eec.19.1796170551171;
 Tue, 01 Dec 2026 16:15:51 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:47 -0800
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001344.2721429-18-wusamuel@google.com>
Subject: [PATCH bpf-next v4 06/10] docs/procfs: Document KALLSYMS_QUERY_*
 ioctls on /proc/kallsyms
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
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Add kallsyms to the /proc file table, and a short section that refers to
the KALLSYMS_QUERY_* definitions in include/uapi/linux/fs.h.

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
2.56.1.911.g883d8bcb20-goog

