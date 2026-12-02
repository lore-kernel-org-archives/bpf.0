Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179170;
	b=F0kDuU+hAo6h7M9Hk+5T2R5ZGtBTTOwhvVuwgusxLTjqTZpbcz2fZYEQ5SAQ0KD71lsv
	 QoOVSFyrbArHSYv6FUwwljWgfjNGfFlnwTaGKAsWbzp9sknU1/8YBwLwidn0Pv+66TMzE
	 gdgQV1R6g0y3WER2GmTgl1SGl/T+zXKEudT9/de54e5OjUZP30z+xCr7z7fsXEkmMNy1l
	 EI78pCp1nqk4SNviRoCoWhCNDRN1MfVG3h8AqI7sEO/S9T034M//AJyqH67H1qkc6LbvZ
	 A/pILMYaNdgDfJRAjt3RK13Qokw+ig00L4LXBUW2lXwe9jwUrKvguDovoeVjejcYD0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uYM6bE3hfstdDWUjpvRSDQ+mOPm6FPie6rLt8UvL9Ag=;
	b=RbxyDxJbAYFlvXY9n6KiFmZGKDK1cKpwDTIc1HjPFv2ZPQdt4DcU1rn7nXQx68Jw4bgG
	 R/3eMuMvUmAyoJE6RLkraddD7+BzIfipxPh+XF4npgwdpR8uJz1YzO+mPzkWh1miGjfPj
	 6NjpH7rIje3/RAyjoUt4rhPI3SH2DeQji/+yj5mkEXcZzMGZGJ8uZDdMYKy0lOOA0MDt0
	 1Ju2GIcKotZgthDIKBEFEmLM9f9T+cYSEcLMudBVaanbHHT+CEDlsiLjl4IrGiVV6v3Xi
	 P5kpGwK8BU02ir7fNsZaJ1UUk7LS+Lc9LTP6tkJLdB4prGWi0kVhP7LQNpkInTW0daA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kEv1hb89;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37B160A2607
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 02:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37B160A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kEv1hb89
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3ae19907a31so12436235a91.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 18:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179169; x=1796783969; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uYM6bE3hfstdDWUjpvRSDQ+mOPm6FPie6rLt8UvL9Ag=;
        b=kEv1hb896QzyA4eKxU1WvnOtzonCkmLbyv6pXol1jmybxkmVPfarplHii3MjdlDD9h
         1QsgYP7Qr2k3qIGhNC2wZHxrxSwcpusYG8n0jbDDijqG/w4cYuvmyLkvnMrRY26suRj0
         +OOT9xU+O0MLZi0uWgW+imTjOg9vASdzRGjszEeRurkoqO5aonwk9VG9LhZLxBby8C75
         +cLuXp178ob7WkKc1zhZ9bYIgCQhNfOMbHp4SjF5sgXYelL5rs67h+RrtesriGY6mhPD
         b206QzccbOWZCsVRNF34jc7hlE2dCibU8tmojvo/HxEdFJP99cUSSKaLCbJdn3Q76pMu
         Q9dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179169; x=1796783969;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uYM6bE3hfstdDWUjpvRSDQ+mOPm6FPie6rLt8UvL9Ag=;
        b=UKbd9ai3axl55shLhcc0kZHcJj+vXPN8ZZ7pcKK7sTPAMktw/tYNWZPCQ9GqnsgZPo
         HhHBbEzFgsl/JdNckfs6AU0o/gcO/uK1PCllla8KXjFXj9vG/sFjU1VjuQSlPli2ONMx
         U0O9im2/Wk6b1Ym7xU4EtHxjtQAzyTloRDo7YYyqdzVzrc1B33xdpt2jZIiQtmFG2tyT
         nz40+i+bQiOdFJP2aJUemSVr4nJ+e9OrrpoDyfRFZIscEVTje51qeRx7mF6rbVurhx4K
         RFurxESgSC8ANWyBekYZq/lTyN5/L31IkbzKesI7752JNFX4G8bXn0Gd4Kt1pbGrIPE9
         B9yA==
X-Forwarded-Encrypted: i=1; AL+hErEWWUjXhFhF2Quyko47ZvenT0B9wjuss850NGIAtWOiUbVaahlB8fRAXCBKxABJIOMvvoA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RK+6IcbofVivngOpTVdwUPV4LtBQsAqFreKxW8b4bSBpgwtcA
	eFtrSsoOAibiEcFcw8IS/uMvACwvkK9FPfOY1EUelkQ65B4bNX0R4I5nl2HR30f4T1sxV3YH9Lq
	SLPH9aLQNn6lY9kyhJRiKHw==
X-Received: from pjbov16.prod.google.com ([2002:a17:90b:2590:b0:3b4:c0b:389d])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3e81:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3b41c7bc57cmr25880218a91.6.1796179168402;
 Tue, 01 Dec 2026 18:39:28 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:09 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-3-jthoughton@google.com>
Subject: [PATCH v2 02/12] btrfs: Don't copy encoded read data to user memory
 when canceled
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"

btrfs_uring_read_finished() copies the data of an io_uring encoded read
to the submitter's buffers with copy_page_to_iter(). It runs as io_uring
task work, but io_uring may also run it with tw.cancel set from other
contexts when the submitting task can't run it: from a kworker when the
submitting task has exited (io_tctx_fallback_work()), or from
io_cancel_local_task_work() when a DEFER_TASKRUN ring is torn down.

In a kworker, current->mm is NULL, and the copy does not reliably fail:
the user half of the address space belongs to whatever mm happens to be
lazily loaded, if any, so the data may be written into an unrelated
process.

Don't copy the data when the task work is canceled, and complete the
command with -ECANCELED.

Fixes: 34310c442e17 ("btrfs: add io_uring command for encoded reads (ENCODED_READ ioctl)")
Reviewed-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: James Houghton <jthoughton@google.com>
---
 fs/btrfs/ioctl.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index ba239d0d1a6d..51ac911c8afd 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4633,6 +4633,16 @@ static void btrfs_uring_read_finished(struct io_tw_req tw_req, io_tw_token_t tw)
 		goto out;
 	}
 
+	/*
+	 * If the request is being canceled, e.g. because the submitting task
+	 * has exited, this may run from a kworker or in a different task, so
+	 * don't copy the data to the submitter's buffers.
+	 */
+	if (unlikely(tw.cancel)) {
+		ret = -ECANCELED;
+		goto out;
+	}
+
 	if (priv->compressed) {
 		index = 0;
 		page_offset = 0;
-- 
2.56.1.911.g883d8bcb20-goog

