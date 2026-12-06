Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520984;
	b=29BeXap3XCHjH6KliqJoNizdedQ206Q7YA4nduU/Z+1bGuPHkl47RWW4uxX5HdBF4dsm
	 CHOJR7rI9XglGWi/RCM5WyRv60XW9uEZ4j5IbA0RqY9otyD4y/DaywD2EhbwULgmuwTxG
	 QQ26bHvtYNhNTISi1YuQngfERAhKLGpvHYUevzCxmF6mlSz1g3+EMnly/ZpJknZ3hOGr1
	 n5HALgJMdwT+LnCPa8FUHXpgkGza8m8QkKwV7z537ygzBp3/ilDwTLOunxmo/FOoCvtxr
	 3d2S0xBVWN6vJieWIDOdNuO/3SAQ+pcUEUkNXddf4VFiLf0wg/n3pn4hpeyxN7P8TSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FoyWxmcgUC+oMoIqduKDuTsCZEXZwiH18uYIyDzrQPE=;
	b=0rkNz4JXlPBgSau4YpephPdMvS4m7TjkNKWOrgxezCu21J54G1FSPDy4L64FHpzhTzcV
	 bnxg5oAcnx/9jKgRkxoCFTLkRv6aqo23dZ3oF1PjhoU4Na0groLzPFL1u0RMLROjITyRF
	 CrmMmdlU7gthbQPJmh7IcgPsMprnh3jH7w9zJKT3gQmmwuJ8Wn87gAyMGWxJy7b2jXiLH
	 KXw1msNRq2R0c5f6fSqqs6ofihbRhCI2MMNRTR961e1pVW6FGWOCRLi1p2WdiidbiUmNx
	 KGPP/jfa89OVJbqFS4XF7N6gr7tBsezRSw09iDWYhq0M3wNFD8kFHiNfG6qJ4d+22VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5RaOska;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC623606A31F
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 01:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC623606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5RaOska
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dfd7870927so387699b3a.1
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 17:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796520983; x=1797125783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FoyWxmcgUC+oMoIqduKDuTsCZEXZwiH18uYIyDzrQPE=;
        b=T5RaOskaIvvMoL0v56XUg3UfxvllOkzo+Nap3eCenqCKTu/ito+oTzXteGtV0CdBoy
         /7u4UoYdFTF0XaeT38+B2cvyxPcwRxk/mpQkwqfPSwvviRVrF438lkSOBP90JOd+ANfK
         mOiSub9kgzS5jTN7YVOaRu3V4eSbe3YgL9LC1Re96ehuDdFyjF3WZa83o3msO+lrVBMv
         A/WMQ1R+zU6xyl4WQIFshNKH+EdhesCsWFpg9vqNNqdO+jq0DPM6D9MlWbrpwTn36ZBc
         cY781lDgZHx0yVpJlQCBuWIKQvNxnSJO+RluxC7zPPJYl9U+k3OH2g2qdAv1bwMQwsHx
         4qYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796520983; x=1797125783;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FoyWxmcgUC+oMoIqduKDuTsCZEXZwiH18uYIyDzrQPE=;
        b=uD00sRfQnytR3USN78ccL0QPJwpN5si+QEy2EwjgcxNNDNzRGkQoqrF5rf+Pi/Izf9
         f7s4OGn3+w9GWXgps1wyWlWJmg7piOlxr4ZIccwYFAw55wTe1Fwfrhxy9WmvNuS3sj2C
         ppwbeB4WjWc4HN38jRurtUFDUdYJ9J+Y5k4K43sJMhmnn7eV0yqFS8mh5LF7Q6i0y+Od
         E7XNvUzio+SwOf3ZrGK8UbvghO1jtlaomLQV+KL146716aaZ3N1kCqskzYw3K/GYoG8Q
         KKT3ExRdjO2dsazi1UJiRfNZttJk4NSa/bzUqMaSLz6z9O+4BjuA66entNjGGNQpSWC8
         CkCw==
X-Gm-Message-State: APuU4Z+G+wKlwUbIxPuiLSI3xZ6cLh/OEfThFD+lqgDQFyAnAosqt9v/
	16+FZV3HaaAbi2AkjB1grOShWhe/N6EwyWdm0Fi9vGgA05BYWbz5CQTQ
X-Gm-Gg: AZFdTZcUTK0+yGb1Cw1AFB0h/zaX/zU6R4RnfCqu3rrTahz0So9UFVVZHnV1eP82yP1
	v1g/YTNx70oMLB7EYWXxLgFvegw1TLIe3Ddai4wLvT4EwH60p7KOa4Ef7jwBHnapTHhk+Sn8TPm
	yqYYw29GOM3S0/u0PhdPwVV4uchEk8FqAlHoXZMZm5G4fZpkJC7ynI6Pc1iJmndXMwkSZ+Pnkiw
	UvlI9OnO4AAxYFrIHOlu93G2IpxFvLoSK1Nv+VGSVzTki0QEQuJnhJ3ZT7aCo8ka1vcNe1tCmcu
	vDI9o2fN8NW54/jDhQcLXmgOonlR0I1KkwgBjWrgxSeekGSKDNLtLajPRSedWxNAkQHysUhYXRv
	pJayrZFrQg14Ba6hMfncZyg0IlAnWg5ONWnPVLeTVX6JsGCAWUTBAflHCR8AFZaq9qL82IYOYy4
	lkBlDx6W+3rC8wU1KOtIQ8C/StZslngymhq1gNLbTxfl+4XDcfaPLHxGCC+hQTa0sFx20F5JBQz
	vyV+rQvDvy1TQqhyW3XHSDFz6NcN9pxEhJxz8pIflnmZKn0JpcFQ+8tw1v242eCFyjILzXP0fYp
	EnQsREKqe4XTU+agkwglmJTpnDrK90B9jKgTqB4Z4obHkR/X2QeetO7F6aHdWETk63RmdwW7CvC
	K4eVvYsZIW+7zIGEjR15wE5BbCkFr5RxirwXlCvKG9HGGsdZGi6kCLIiQd++K2Pc8s2PZScCMCQ
	==
X-Received: by 2002:a05:6a00:e11:b0:8dc:a4ea:43de with SMTP id d2e1a72fcca58-8de2dcfe1dcmr5774285b3a.42.1796520983000;
        Sat, 05 Dec 2026 17:36:23 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.249])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm3859660b3a.21.2026.12.05.17.36.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:36:22 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: torvalds@linux-foundation.org
Cc: bpf@vger.kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [GIT PULL] BPF fixes for 7.4-rc6
Date: Sun,  6 Dec 2026 01:36:21 +0000
Message-ID: <20261206013621.3015100-1-alexei.starovoitov@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Linus,

The following changes since commit 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046:

  Merge tag 'io_uring-7.4-20261127' of git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux (2026-11-27 18:56:58 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf.git tags/bpf-fixes

for you to fetch changes up to 3f3cec96f838bb02b3b831cfa9cbf112c2b23741:

  Merge branch 'bpf-fix-skb-transport_header-after-a-decap' (2026-12-06 01:11:26 +0000)

----------------------------------------------------------------
Small fixes for various bugs. The main themes:
. fix use-after-free in links to modules that fail to load and in inode
  storage
. add missing checks to file reads in lib/buildid
. fix skb->csum after bpf_redirect_neigh() and skb->transport_header
  after a decap

- Various fixes (Avi Weiss):
    - Prevent reopening BPF token inodes
    - Clear invalid tail bits when populating a cpumask

- Use the checked TCP header length in the syncookie helpers
  (Björn Töpel)

- Various fixes (Chris Mason):
    - Reject raw tracepoint and kprobe_multi links on modules that are
      still loading
    - Destroy inode storage after an RCU grace period
    - Check the file mode, file type and offset before __kernel_read()
      in lib/buildid, limit the number of ELF notes per parse
    - Read the pid ns once in bpf_task_from_vpid()
    - Fix skb->transport_header after a decap with
      bpf_skb_adjust_room()

- Fix stale skb->csum in bpf_redirect_neigh() (Jiayuan Chen)

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
----------------------------------------------------------------
Alexei Starovoitov (2):
      Merge branch 'bpf-don-t-attach-links-to-modules-that-are-still-loading'
      Merge branch 'bpf-fix-skb-transport_header-after-a-decap'

Andrii Nakryiko (1):
      Merge branch 'lib-buildid-fix-a-few-bugs'

Avi Weiss (2):
      bpf: Prevent reopening BPF token inodes
      bpf: Clear invalid tail bits when populating a cpumask

Björn Töpel (1):
      bpf: Use the checked TCP header length in the syncookie helpers

Chris Mason (10):
      bpf: Reject raw tracepoint links on coming modules
      bpf: Reject kprobe_multi links on coming modules
      bpf: Read the pid ns once in bpf_task_from_vpid()
      lib/buildid: Check FMODE_READ before __kernel_read()
      lib/buildid: Check the offset before __kernel_read()
      lib/buildid: Check the file type before __kernel_read()
      lib/buildid: Limit the number of ELF notes per parse
      bpf: Destroy inode storage after an RCU grace period
      bpf: Don't use an unset inner transport header
      bpf: Keep skb->transport_header for ESP offload

Jiayuan Chen (1):
      bpf: Fix stale skb->csum in bpf_redirect_neigh()

 include/linux/bpf_lsm.h        |  4 ++--
 include/net/tcp.h              |  8 ++++----
 kernel/bpf/bpf_inode_storage.c | 40 ++++++++++++++++++++++------------------
 kernel/bpf/cpumask.c           |  2 +-
 kernel/bpf/helpers.c           |  7 +++++--
 kernel/bpf/token.c             |  1 -
 kernel/trace/bpf_trace.c       |  9 +++++++--
 lib/buildid.c                  | 37 +++++++++++++++++++++++++++++++------
 net/core/filter.c              | 29 +++++++++++++++++++----------
 net/ipv4/tcp_input.c           |  8 ++++----
 net/ipv4/tcp_ipv4.c            |  4 ++--
 net/ipv6/tcp_ipv6.c            |  4 ++--
 security/bpf/hooks.c           |  2 +-
 13 files changed, 100 insertions(+), 55 deletions(-)
