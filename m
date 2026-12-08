Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751833;
	b=bbaybIj1TbWCCaGBreM896r/PkvR9Hpb1OqnTF4nfDavVjW9xYupY0YnZi/DsVJFOEq5
	 4BNhkSiyN/nVmlQhcbMexQEfgP/RZLXRdp1IqsqK0Fe9x/jRateOQ0/rVlpPGcKt9iw67
	 V9k2Ta8cNqEU1oQpQcgxv9DR4HHjpjiBdV4iZTjW9HMgYpCgSeTaqvlitIFE/WD2c720W
	 ibdIyMEiY+nQ+ZAfoy6l0g+OHWHDEq/PW3FfA0dFdjsxHA+J8mQPjLWXSbWfYngfNbuk3
	 vgKpX79H3i9EHM+R8eQY+5j5ELNHgZ1pRSvgf2uJmKKvhXntNMGoSifSGLxGwjq2vlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tt7gDHyG5PZMnPkF09kAjKLv+RaJrnuYJnYtWZOLJmk=;
	b=K7UuRlNjHdx6gHKEpHjQr2faT8q8zaVez09f/PwDzGGvC0HtUqhAdW5VnxZz4v9s8HwD
	 Jz3gjiMJm0iAajgacw78BkFKqF62H50FjuX4sqMF/2o30uTWEblfwn1EZK0MQNaJ55N4d
	 EKAR21i8ZK4Nt3mP4hZmbrL1o8KQlbxkKku4LqHEn81iH9lww5SRcVBo/JSl/2PGGLqP8
	 n/Z/X2HK9KKn8FBos4AFTRUPtt/biILLkbUzu31o5ciDdFtunZ3PjwWZ/r8ese5WOktTn
	 8EU/nJtf8ibHIovmuu6UcsQPlLSYDH8LMEV6g7s1mHzSAt3u8eGseloGV9zv3Cx2FZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Whrd0Lda;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A25F606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 17:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A25F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Whrd0Lda
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38747f42472so5876eec.0
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 09:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796751831; x=1797356631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tt7gDHyG5PZMnPkF09kAjKLv+RaJrnuYJnYtWZOLJmk=;
        b=Whrd0Lda6VFEbVBgfQ7iZLXKRrIa1cxKvNqm/NoGdiEHADBeJQFFqmjcZRpKfjSyyb
         UjU2lX9Aw0qEFyp6pPsFqwNicsHN0ZV5dJNIPw1dkfpNYJ+YZtKxtbjJRiBKzFEgiV66
         cqJRM3y3G404AJJHR10zGW/T9HcLv1I1A8V30=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751831; x=1797356631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tt7gDHyG5PZMnPkF09kAjKLv+RaJrnuYJnYtWZOLJmk=;
        b=ltgI7iAES/Jgk8CTaNKvoRdtphSkmTPT6scsBEtJXMyKiNeEsCXC3MJpCiZY4QeWXd
         818DMUtBnT0VW3WZn9fvFzc8+EE0l/jcT8JwugPLN/XBP4X4FB9Zt2UErbY1sqiJj+2E
         Kn366oPe5Dx5g8HzLHGJumhMaxek5Po87/25p3uAN5sNG9AIG9bbyZy0hDZUj7KBoBnh
         EFYRwAdhfcEznF4u1GZGqYarr5f9sKnE26q9N7du3pjLQl7EfofSppYfZjymP1mspgaa
         o5dhnWv8GO+dAqlOuv6sBUuQsoYZU1I8uBkt9PulS5EGIT+4hO8aAGmwXYWTPy13mY8+
         hWMw==
X-Forwarded-Encrypted: i=1; AL+hErEzViY/HVz0uOnt/O3lemAhN+AhGDl3ab2NEytqDHrnkWNWN4YgkDg2Mx7OBjY/dWcMmss=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyWK/QBAsWjEQ15zozXjnHfrDh6vQarW0yryuyGfA3qsq5b5OE
	j8baO8O/hvHTzxYaK0n/rlcsLB0q7TwpUI3nCNaffNAFU4FsUIAMlsE04theSVUjA40=
X-Gm-Gg: AZFdTZfH6cbGbxuapUQXDNdZgKZ9RgDzsg5m6y1jGubqYwW03rmttTx2+tlwgzQVqHV
	dv9AmNZxmyb2iZLQWCQX5h9ZZxPau1J5pVYlLmemBklCPKlbUoKQWUczvinDDl31JtNo+u50eR8
	V8xFirPSsRA4IAb1ki6mLF4R94nBT3d57SPIB+eVdtr42cQfIDSiViGjpBo4Os5adU8WAR3rJR9
	I/8sw26LG2W/cXwfgzExqrpnFTNmgq5zxNU5ALFNgpEjbZQRhrS+rl6Z/jsjFgPv+AfEHPIbYY4
	MLW4N+wBKcAHByfTfslOvD01lMM8bygiSYI8sHJPzvmz7I9fXkGdT6U8Yq5jGhtnxhdrVGJYKAs
	R8ShP31cJYx6ZqymRrvFRbMNn1T0wl7Jzqnla46bvzN+kL7Tt5GfRBnWvobC1/Uum/MRBQDpzhT
	KGAzryxH7aHHBcX893lhyYyXMXKVGKHQqOWjW5eAxwaka3cp8Ky35a6HimYj4Al54OU6yMR7m4G
	Ybr4gO1yUPpbyJQ65qXyPOdP/Ujc1LKZZi0SdiHC0bpo9xn6W7ok3EhuuTmBlgkHBkDvvUGLwwB
	cULVSQikNtCSku+fnb8RpM5cS+gI/MN4KEnFh+hWAF8l8ugXZ4G8JtyDq17X9Uo74rrbIBjpdOd
	UDQqKUMyJ8sxGTf+q+5H4yqQHHPKEN1NxwU4ocNoGoo8N8NwzDG/fQVjvvjAu0Mho
X-Received: by 2002:a05:7300:7f26:b0:381:d92e:ecab with SMTP id 5a478bee46e88-389bc32a39fmr186644eec.11.1796751831148;
        Tue, 08 Dec 2026 09:43:51 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm59682241eec.14.2026.12.08.09.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:43:50 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Andrii Nakryiko <andrii@kernel.org>
Subject: [PATCH] module: Ignore SHT_NOBITS sections in any_section_objs()
Date: Tue,  8 Dec 2026 23:13:44 +0530
Message-Id: <20261208174344.478067-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

find_module_sections() looks up .BTF, .BTF.base and .BTF.inline with
any_section_objs(), which returns sh_addr and sh_size whatever the
section type.  elf_validity_cache_sechdrs() does not check SHT_NOBITS
sections against the image, and move_module() skips one without
SHF_ALLOC, so its sh_addr is left pointing into the temporary image at
an unchecked sh_offset.  btf_parse_module() then copies sh_size bytes
from there.  A module whose .BTF is SHT_NOBITS at offset 0 and one byte
longer than the image gives:

  BUG: KASAN: vmalloc-out-of-bounds in kvmemdup+0x46/0x60
  Read of size 2217 at addr ffffc90001696000 by task hunt/9466
   kvmemdup (mm/util.c:178)
   btf_parse_split (kernel/bpf/btf.c:6995)
   btf_parse_module (kernel/bpf/btf.c:7132)
   btf_module_notify (kernel/bpf/btf.c:9510)
   prepare_coming_module (kernel/module/main.c:3387)
   load_module (kernel/module/main.c:3572)

Only a caller with CAP_SYS_MODULE can load such a module, and with
module.sig_enforce=1 an unsigned one is rejected before it is parsed.
By the code, without KASAN the copy reads kernel memory outside the
image and oopses if it reaches an unmapped page.

A SHT_NOBITS section has no data in the image, so treat it as missing.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 36e68442d1af ("bpf: Load and verify kernel module BTFs")
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on d70570cf8003 with KASAN and CONFIG_DEBUG_INFO_BTF_MODULES=y:
20 of 20 such loads hit the report before, 0 of 20 after, where
init_module() returns 0 and the module has no BTF.  Modules with a valid
.BTF or none load as before.  A SHT_NOBITS .modinfo or __versions makes
get_next_modinfo() or check_version() read past the image the same way;
that is not changed here.  Reproducer available on request.

 kernel/module/main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/module/main.c b/kernel/module/main.c
index 34e0204ea37c..3b0e0d191acc 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -336,6 +336,10 @@ static __maybe_unused void *any_section_objs(const struct load_info *info,
 {
 	unsigned int sec = find_any_sec(info, name);
 
+	/* A SHT_NOBITS section has no data in the image. */
+	if (info->sechdrs[sec].sh_type == SHT_NOBITS)
+		sec = 0;
+
 	/* Section 0 has sh_addr 0 and sh_size 0. */
 	*num = info->sechdrs[sec].sh_size / object_size;
 	return (void *)info->sechdrs[sec].sh_addr;
-- 
2.34.1

