Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630813;
	b=QpH0921gud3qCt6s1SCc+FtC4Gamf2bSux4Ycm2SInwkrx/HPskFqtN2mmwPki8HNQZR
	 Hi6xvWhTv21bIVwjQPPMOV5oywIqlA/dhgBAdyR82F1NSdxEKWxM9290mnG0OrClDzjyL
	 92JJKiGnGC9CPfRiONU+aEIeCWFv1SN2FZn24+tPFPn0lr2jXI/PPtalTwh7scdSVgzcs
	 8M8B+B+TMgp0d49ycFWG1LP5379xvP4GasH+Y7NuOY8rxbfVPSZBuJwgyzznKypaMSf2a
	 0WYHp7l4wLpRs4JGmSbuyGb7Y8+rDaB+FpaHeF1jzs6z3djGkqRwZBoWG1bJE6Bv6iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630813;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=V+G49z+veDpYziCYzSAJQ893GZ+mZXDO85zSVSH9HR0=;
	b=vREeKPx33qmy5kSIBsIq4z3MVtCYdxQM+3+V8McBFq38u4CjzvtZfUfBAkucp0vfAAAz
	 1ygBz0B0LMjxXA683pGaLLFOFG4ZOLireKWc6ognDoRj8LDHGlqL1Dzx/NwA7Lgc/RQCj
	 TmPaOeRAgwu4uPxJqG7c6S1+JaEnW98bNrpxKlImu7O6bvNXzwV1ZIoBwsfdDe2FVW9Iy
	 eS7DUMaMiUoljJjc1K5wt+Zx5NjstZY+rk9AfntoPERkmXEyIQIr5Dms112ATnNm+zqzw
	 m5Zkjv2vhf53FuwWhPJLR0VAMPrWDe73A9hjPKfFyeKIi25tyNOxpODFbHnKQNLrRuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b="Db/xINS3";
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD97606A31F;
	Wed, 30 Dec 2026 11:40:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD97606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=Db/xINS3
Received: from abreu (ip-095-090-245-133.vkd79.pools.vodafone-ip.de [95.90.245.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 953E94C5E4F559;
	Wed, 30 Dec 2026 12:39:09 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Andrew Morton <akpm@linux-foundation.org>,
	Anastasios Papagiannis <tasos.papagiannnis@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Alexei Starovoitov <ast@kernel.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] mm: Build remote string copy only with BPF_SYSCALL
Date: Wed, 30 Dec 2026 12:38:57 +0100
Message-ID: <20261230113900.536865-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798630751; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=V+G49z+veDpYziCYzSAJQ893GZ+mZXDO85zSVSH9HR0=; 
	b=Db/xINS3gV7Zzo+vc9+UxURHjrqUUBUDeEAGJFx5YdL4VSYAZXlIEJgNn2T2RFlqf8vRmCCDv96F
	Ms/h03WpcBgH/lVf3v8f8SJW+sf+2fKYqbmWPqtllwibuI810wqohTuksMqFz3ovocdhLYlVN4iDdB
	3jgvBeofiNcEWRf6Glt8j6amKksHl4u4wo1fHRzs2YF0jJ6BKtU2TUTuoqB36UTRvyM0pnFpjIajyk
	OCRGci+NonnIIPGT033dzD3r51f2kNF3bZ6QtmpsMF7NLAyj2uAziG9u0FoId8MghFZI6IN6iLFo1X
	3x72u6k0YN6fl+4kfuR0Mtkh1JpS/ClQ==

copy_remote_mm_str() and copy_remote_vm_str() are only used by BPF
helpers, and copy_remote_vm_str() used to be built only with
CONFIG_BPF_SYSCALL. The commit adding copy_remote_mm_str() moved the
code and dropped the guard, so kernels without BPF got unused code.
There is no other effect.

Restore the guard, and cover the new function and the declarations with
it.

With GCC 12.5.0, this shrinks the text of tinyconfig by 400 bytes on
i386 and by 512 bytes on x86_64. For use cases like putting Linux in the
flash ROM chip, that is a win.

Fixes: 69d38c792c53 ("mm: Add copy_remote_mm_str()")
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Claude Code (claude-opus-5-6) found the size increase by comparing v7.3
    and linux-next tinyconfig builds, and wrote the patch and the commit
    message.
    
    i386 and x86_64 tinyconfig and defconfig build without new warnings, and
    an i386 kernel with a serial console and an initramfs boots in QEMU. For
    mm/nommu.c, RISC-V nommu_virt_defconfig builds with clang 23.1.3, with
    and without BPF_SYSCALL.
    
    copy_remote_vm_str() is exported, but has no modular user in the tree.

 include/linux/mm.h | 2 ++
 mm/memory.c        | 2 ++
 mm/nommu.c         | 2 ++
 mm/util.c          | 2 ++
 4 files changed, 8 insertions(+)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index f5c95195de03e..36fbea5da2360 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3585,10 +3585,12 @@ extern int access_process_vm(struct task_struct *tsk, unsigned long addr,
 extern int access_remote_vm(struct mm_struct *mm, unsigned long addr,
 		void *buf, int len, unsigned int gup_flags);
 
+#ifdef CONFIG_BPF_SYSCALL
 int copy_remote_mm_str(struct mm_struct *mm, unsigned long addr,
 		void *buf, int len, unsigned int gup_flags);
 int copy_remote_vm_str(struct task_struct *tsk, unsigned long addr,
 		void *buf, int len, unsigned int gup_flags);
+#endif
 
 long get_user_pages_remote(struct mm_struct *mm,
 			   unsigned long start, unsigned long nr_pages,
diff --git a/mm/memory.c b/mm/memory.c
index 642cc61cc496d..f6b970624132b 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -7590,6 +7590,7 @@ int access_process_vm(struct task_struct *tsk, unsigned long addr,
 }
 EXPORT_SYMBOL_GPL(access_process_vm);
 
+#ifdef CONFIG_BPF_SYSCALL
 /*
  * Copy a string from another process's address space as given in mm.
  * If there is any error return -EFAULT.
@@ -7670,6 +7671,7 @@ out:
 		return err;
 	return buf - old_buf;
 }
+#endif /* CONFIG_BPF_SYSCALL */
 
 /*
  * Print the name of a VMA.
diff --git a/mm/nommu.c b/mm/nommu.c
index a971c12f27321..7ac22d3d3af68 100644
--- a/mm/nommu.c
+++ b/mm/nommu.c
@@ -1741,6 +1741,7 @@ int access_process_vm(struct task_struct *tsk, unsigned long addr, void *buf, in
 }
 EXPORT_SYMBOL_GPL(access_process_vm);
 
+#ifdef CONFIG_BPF_SYSCALL
 /*
  * Copy a string from another process's address space as given in mm.
  * If there is any error return -EFAULT.
@@ -1780,6 +1781,7 @@ out:
 	mmap_read_unlock(mm);
 	return ret;
 }
+#endif /* CONFIG_BPF_SYSCALL */
 
 /**
  * nommu_shrink_inode_mappings - Shrink the shared mappings on an inode
diff --git a/mm/util.c b/mm/util.c
index 8073af6708fbc..4b521bd1823d8 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1073,6 +1073,7 @@ out:
 	return res;
 }
 
+#ifdef CONFIG_BPF_SYSCALL
 /**
  * copy_remote_mm_str - copy a string from a remote address space.
  * @mm:         the remote address space
@@ -1132,6 +1133,7 @@ int copy_remote_vm_str(struct task_struct *tsk, unsigned long addr,
 	return ret;
 }
 EXPORT_SYMBOL_GPL(copy_remote_vm_str);
+#endif /* CONFIG_BPF_SYSCALL */
 
 int __weak memcmp_pages(struct page *page1, struct page *page2)
 {

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.56.1

