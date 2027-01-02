Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899060;
	b=syZOZKDUS5EFIztDM2Cw7j9gRXxRsdK3qlci/0v2StL/Dt20eu/R4jOjEPn1htvdzf/R
	 FtIRgDkiGYDEQAJa7eJdTkaw2ur56nyLW0sR4un6/4GXjMcmXSHvhGR/LJAE4QYsjL74e
	 2COmJPwZSXN02PgVvQ1AgveM9DqOVl4oASa1wx61hM6oZXhweHPYgcowr/jEHCyM+msvE
	 NZAx5JV+arx0S+IA+ueo68NFIcATy4/i3t1ZEg6wbBP87REwttdaOvPiixa+Ko3pGyOG6
	 cqH2avHHyTUR0AcoXcrWeusUJD6V75UpGeBkhoyeDf0cWhi/LpMxfH1fO26XVjl0NsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=x7v3FWcYxN/4vLMgFWUbwm4EgjQr162mMxpyk2HUWno=;
	b=2gf9QL7N/5tl/8+qYcioccWmXTME6L/yeQf2LfCPBS+LFqwoiaNt9XCkcULJH9SCBYOl
	 LOyoiJjHiztxR6Ti8xLD/EhhOermPK65Q4la0MCLxxjyzFfimfpNpcCDKjcbCj2lwmd8l
	 Gohsgkqx23gtKnrg3e/IZ0+21UbpOxYf1ZCn2MeCwl0+6JcOwmKFhm/vWteiQ4ZCBEery
	 LAF05kcurDkFDuQp4Rn2HjmXtOIfkKe1pRIHR2UCk0f0lEyjdH75+iflGjScW6eLrOxWU
	 ZJgqbKTECOLs2C+TYyZjUFZFJgQ5QM+BbZYzw7Va3kal6PBZ+N1zs/ZfCsVWLIgSdfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKfYWAAX;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6221A606A31F
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 14:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6221A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKfYWAAX
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so6105877f8f.0
        for <bpf@vger.kernel.org>; Sat, 02 Jan 2027 06:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899059; x=1799503859; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x7v3FWcYxN/4vLMgFWUbwm4EgjQr162mMxpyk2HUWno=;
        b=mKfYWAAX71v2JVfyhLzhLS22RDVolacmxIhObacLt4FxqvD6W+6R9D9q6f+a5kqoOH
         9rLqFf/E4hM1X1fgQ5Sj8O2BerI4oEUTnP1qKcwzaDRsQFJOg6mYOhcfL7UO4rK/KGj+
         g5101AnSY8HfIDLKDL3rGcvfUXkOBiPX1mzTdr7B69bkMq/NylwhMHKfGcB41EFcM9Wu
         t8bXqRIGO/l/EHOpH5MqSzN69Q6U+1Xq/UY+AjqWdt5G+zJh3JI0fbLQ+BXuWlpAYEMc
         Cb1+tSmsBVkm9rEOvTN2iCD+kRA1kNBzgXN7Z7FTpb1mY+F21hEu0EdaGt/t9dpD8ZKR
         E33g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899059; x=1799503859;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x7v3FWcYxN/4vLMgFWUbwm4EgjQr162mMxpyk2HUWno=;
        b=ICNasxJgy/3drI0d6ISgPGLgXsE3eoXRssZnw/HdKLKTGRblRIv/CO/1GWlTSAEclB
         Fbwrpivf/nOvkoS5V2a8K+KFWv+bEG711ysj62/jljbnvQUd4hP6nmEpNof13b0VI0++
         lI8m5yXQqvdvO54PWsUH2Vq7PF6AIFSytx0sNNHw2fxTk2fdsySCz0oX7DAMyUxkl3qw
         lh3ABxoUa5DTNprH3VrRdqTGAuiZ2GTVkSHhrECskx+QpNRP1XB8X6UG9WDcfBSCWpl2
         JVjB80njuGyVY7R8YDv7tdLaYSM6YzalKyhCy/uGJW1ywzLKl3/qKarh+vzOiu93wXQt
         qsmA==
X-Forwarded-Encrypted: i=1; AL+hErFS5ytk3nDb147KBUAPRMI/SZD5XZxl5MGf4e2Ed5scgi8dWCSxWZegA2+5ARybM9oDMMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE55AneoQ+Kqf5ZQCtIVwvk3c1CZiE7jqGpCpD9LVDA4PlA+anX
	/gVnTI5VeCZop9CO6aPwxebf+lQ8yh8pPEweb91tl4LIbbS+TbpSlIep
X-Gm-Gg: AZFdTZcGXZH4fYsh/gJSLLtTXdRngn1nzm+ZLmPKPO7G9TVE6TtIFjsjV51zM7fPoxY
	UJyp7so4vTkEFikp2eYANRGMaD4y1/ENSUEYjtAtnF3zC7Hgc5fhZlATyttupIfQQwwa0rra5Dl
	EPn4oQlKRcRT+9d4Xmw9Ygbn3uSVEsU6xYzEfz1Sz5VWETl67J/Wd5ySo1NkspVq/1HSByTpDgz
	sPjA5TCnNyvdV3iSqICpQMshKNO82NlbARdOXQh8ZHUrki7Upczvsg4LWucA86mzsQZBrE8Xv9g
	IXGlF6ra3LciyLC7OfCKHKblV5HQw6ofIOFQCIv/RQztpb5gmt6Our+yZPpkpDCdHZ0qxvARwca
	QdnnyfZUtX7uqSVRtF2t9Otsu2BgEwueCjTlXxpxPvAbEsUogQTw+8SX6X9xoZYgz1WVB7dosjA
	KbJ+jViUzgJGNlFzaTy/DTJq8I6WL/srerCr9Rq3F+2550l6BlnHNmK1zD5ElM5WvuzNdjpvB4/
	G744ADzPqllmgX59YD5UKrtXjNgPrliHX1CkBgYMwtrKGYCoxTw4IXoGaSJRd36ue+OOxGkLXZ/
	ydC3EvcHAG3t7kd/GyAiwjA=
X-Received: by 2002:a05:6000:4b07:b0:4d7:a608:3795 with SMTP id ffacd0b85a97d-4f00dbfc839mr55472722f8f.23.1798899058471;
        Sat, 02 Jan 2027 06:10:58 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm58827134f8f.2.2027.01.02.06.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:10:58 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Sat, 2 Jan 2027 15:10:55 +0100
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
	adrian.ratiu@collabora.com, Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>
Subject: Re: [PATCHv3 bpf-next 2/8] bpf: Add user memory kfuncs
Message-ID: <azkFb_InMGsvx-cL@krava>
References: <20261105102343.311331-1-jolsa@kernel.org>
 <20261105102343.311331-3-jolsa@kernel.org>
 <af5933f4-4306-41d6-a5de-c78d1aedbf75@kernel.org>
 <ay_cEM8Cbzp4j1ZA@chrisdown.name>
 <azBGOkzK6Ekvuheh@krava>
 <azFFY6JPXG5F35PT@chrisdown.name>
 <azPFIhbC8IyWC43v@krava>
 <azPsLquASVObKnHO@chrisdown.name>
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
In-Reply-To: <azPsLquASVObKnHO@chrisdown.name>

On Tue, Dec 29, 2026 at 05:21:50PM +0000, Chris Down wrote:
> Hi Jiri,
> 
> Jiri Olsa writes:
> >data is written through the file before it's mapped, so the
> >process never has writable view of it, there's no rwx mapping
> >and no rw- to r-x change, so it works with PR_SET_MDWE
> 
> Thanks, this looks much better to me. A couple of suggestions:
> 
> - kernel_write() applies the target's RLIMIT_FSIZE, so if that's 0 (eg. in
>   sshd's sandbox) the process gets killed by SIGXFSZ. Setting i_size and
>   then filling the file with shmem_read_folio() avoids that.

right, I can reproduce that, fixed with shmem_read_folio

> - memfd_alloc_file() doesn't check vm.memfd_noexec, you can pass just
>   MFD_NOEXEC_SEAL instead, since one can still map that r-x.

ok, changed

> 
> >it can't touch existing mappings
> 
> Are you sure?
> 
> It looks like bpf_user_munmap() still can, at least, I don't see any reason
> why it couldn't.

right, I meant just the new kfunc.. bpf_user_munmap can unmap anything
and together with the new kfunc we could get new code mapped in place
of the old one

I guess we either somehow limit it to mappings created by the kfuncs
or remove it

> 
> >it uses memfd_alloc_file/memfd_add_seals, which so far only
> >memfd_luo uses, I'm not sure that's ok
> 
> I think so, but I've copied in Hugh and Baolin in case they or David would
> prefer something else.

thanks, the current version of the kfunc is below

jirka


---
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 90c114d9bbb4..67842f913a08 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -34,6 +34,10 @@
 #include <linux/mm.h>
 #include <linux/mman.h>
 #include <linux/limits.h>
+#include <linux/memfd.h>
+#include <linux/shmem_fs.h>
+#include <linux/highmem.h>
+#include <uapi/linux/memfd.h>
 
 #include "../../lib/kstrtox.h"
 
@@ -3894,6 +3898,91 @@ __bpf_kfunc unsigned long bpf_user_anon_mmap(unsigned long len, unsigned long pr
 	return vm_mmap(NULL, 0, len, prot, MAP_PRIVATE | MAP_ANONYMOUS, 0);
 }
 
+#define BPF_USER_DATA_SEALS	(F_SEAL_SEAL | F_SEAL_SHRINK | F_SEAL_GROW | \
+				 F_SEAL_WRITE | F_SEAL_EXEC)
+
+/*
+ * Fill the file through its page cache. We can't use kernel_write(), because
+ * it applies RLIMIT_FSIZE of the current task and sends it SIGXFSZ.
+ */
+static int bpf_user_data_fill(struct file *file, const void *data, u32 size)
+{
+	struct address_space *mapping = file->f_mapping;
+	struct folio *folio;
+	size_t offset, len;
+	u32 pos = 0;
+
+	i_size_write(file_inode(file), size);
+
+	while (pos < size) {
+		folio = shmem_read_folio(mapping, pos >> PAGE_SHIFT);
+		if (IS_ERR(folio))
+			return PTR_ERR(folio);
+
+		offset = offset_in_folio(folio, pos);
+		len = min_t(size_t, size - pos, folio_size(folio) - offset);
+
+		memcpy_to_folio(folio, offset, data + pos, len);
+		folio_mark_dirty(folio);
+		folio_put(folio);
+		pos += len;
+	}
+	return 0;
+}
+
+/**
+ * bpf_user_data_mmap() - Map a copy of data into the current process
+ * @data:     Data to map, in kernel space
+ * @data__sz: Size of the data
+ * @prot:     PROT_READ or PROT_READ | PROT_EXEC
+ *
+ * Copies the data to a sealed memfd file and maps it privately with
+ * vm_mmap(), so the mapping is never writable. No mmap(2) syscall is
+ * made, so seccomp filters do not apply to this mapping.
+ *
+ * Return: The address of the mapping on success, or an unsigned-long
+ * encoded negative error code.
+ */
+__bpf_kfunc unsigned long bpf_user_data_mmap(const void *data, u32 data__sz,
+					     unsigned long prot)
+{
+	unsigned long addr;
+	struct file *file;
+	int ret;
+
+	if (!bpf_user_mm_ok())
+		return -EPERM;
+	if (!data__sz)
+		return -EINVAL;
+	if (prot != PROT_READ && prot != (PROT_READ | PROT_EXEC))
+		return -EINVAL;
+
+	/*
+	 * MFD_NOEXEC_SEAL memfd is in line with vm.memfd_noexec sysctl
+	 * and can still be mapped as executable.
+	 */
+	file = memfd_alloc_file("bpf_user_data", MFD_NOEXEC_SEAL);
+	if (IS_ERR(file))
+		return PTR_ERR(file);
+
+	ret = bpf_user_data_fill(file, data, data__sz);
+	if (ret) {
+		addr = ret;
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
@@ -5347,6 +5436,7 @@ static const struct btf_kfunc_id_set generic_kfunc_set = {
 BTF_KFUNCS_START(user_mem_btf_ids)
 BTF_ID_FLAGS(func, bpf_copy_to_user, KF_SLEEPABLE | KF_PERFMON)
 BTF_ID_FLAGS(func, bpf_user_anon_mmap, KF_SLEEPABLE | KF_PERFMON)
+BTF_ID_FLAGS(func, bpf_user_data_mmap, KF_SLEEPABLE | KF_PERFMON)
 BTF_ID_FLAGS(func, bpf_user_munmap, KF_SLEEPABLE | KF_PERFMON)
 BTF_KFUNCS_END(user_mem_btf_ids)
 
