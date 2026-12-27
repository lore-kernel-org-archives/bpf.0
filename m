Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337677;
	b=Kj8uBHoEslQWY0q1X/7ea4e3zKK33ku/MQF8+DI14Gn7b236sQIjvLhrZtj25IDaoLjQ
	 tEPMS1Xa5AMDOPBFk4qDvr3fT2OOgyBI4dqv6qOMiB6+Xs5xE7kn4YK/YmBsEFQ+IvgeF
	 5OWciFiXqAUvNG1iakCM+Uqvdig69Pe1VZ6dF3ve9OFU49YOM1LbfH1b1+N6Yin3otXA3
	 7JXnEdIXfz/PKEs/cpu50n3AiLaF868CnfZ4y7zuxRY7TsuB+ubQvyEkh/MhqbvqzwnXF
	 wldSPKy5HjFhOakTTyfZq2TL552xaXjNIpDs37xmZisGjEKIU0Jpr1b+vHQEEBdAbPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337677;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:X-Original-From:
	 Subject:Date:Mime-Version:To:Cc:From:Content-Transfer-Encoding:
	 Message-Id:X-Mailer:Content-Type;
	bh=ywezeV4x2RUHc7Uppy261t4hbk7uG7RbS8DxFJEYcms=;
	b=EdcJN8K4osfWzf92Iz8+tD0jEw6DQ3ysOoJdt3cuZwGhW45f/qtuwFth9oS0/hnnD1YW
	 gtaZIZfjUNqHltYzSdDam93EczozkBgkEkHkQV3ZAB8zQXNNk8vSWFbnFa4UMqXYfPGem
	 rkFvjgiXHRGOw3CW7MLcDVpMDZSKd9NobWpuOxEBZq0kvXXmANAmGT+0kGKZTWp8MYVDj
	 sslxpagSiapEzBefDTJQgZb54+Mrd019FC4D0lDBx7JZxxp0ZUOMtmc/a8VdsaMVRLSzu
	 nDoFgvssckBxGEEOMWxfoOckJm50uKQIGBylIpVlJpBpMe6sdnspQi5qUv7oKEjjzgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="OnWX+/df";
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7880E606A31A
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 02:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7880E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=OnWX+/df
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798337670; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ywezeV4x2RUHc7Uppy261t4hbk7uG7RbS8DxFJEYcms=;
 b=OnWX+/dflsv87NtcB7ogLVApxplGStZrinpKPgRMtgsZkHRhedhxBQGe/h7GLtM+9mBD/k
 KW2UjBBKb/7lnQmAc4fsB+itdfxzs29+XDJc0yn4a2YJ6PtzjD7Z0urgeX8oY/SUP9OjIs
 d914f3DX41GXL8FXZQk1LY+pgwzK9A3b1vV/A7bG7+7FJOtVvz4a1fdmockEv7JFDBw6d9
 XYa0aaNMdhStQSLss/69TB39zG1iXaBmuHQNBdbR7QphoncMWVdlvZqYipnwbNqpO0pWO7
 pnpfSJ0GN9vr4/xuOczqe3wLa0VDVVpEEg5+2Vzi5+nRmoWS+8GO7InfCXq1ig==
X-Lms-Return-Path: <lba+26b307484+ed1bb2+vger.kernel.org+panweiping@bytedance.com>
X-Original-From: panweiping <panweiping@bytedance.com>
Subject: [PATCH bpf] bpf: Fix refcnt leak in prog_array_map_clear()
Date: Sun, 27 Dec 2026 10:14:12 +0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
To: <bpf@vger.kernel.org>
Cc: "panweiping" <panweiping@bytedance.com>, 
	"Alexei Starovoitov" <ast@kernel.org>, 
	"Daniel Borkmann" <daniel@iogearbox.net>, 
	"Andrii Nakryiko" <andrii@kernel.org>, 
	"Eduard Zingerman" <eddyz87@gmail.com>, 
	"Kumar Kartikeya Dwivedi" <memxor@gmail.com>, 
	"Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, 
	"Yonghong Song" <yonghong.song@linux.dev>, 
	"Jiri Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, 
	"Ihor Solodrai" <ihor.solodrai@linux.dev>
From: "panweiping" <panweiping@bytedance.com>
Content-Transfer-Encoding: 7bit
Message-Id: <20261227021412.379994-1-panweiping@bytedance.com>
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8

prog_array_map_clear() is the map_release_uref callback for
BPF_MAP_TYPE_PROG_ARRAY. It is invoked from bpf_map_put_uref() when
the last user reference (usercnt) drops to zero, and it defers the
expensive slot cleanup to aux->work:

    bpf_map_inc(map);
    schedule_work(&aux->work);

The increment is meant to keep the map alive until the deferred work
calls bpf_map_put(). However schedule_work() only queues a new work
item when the work was not already pending. queue_work_on() returns
false if WORK_STRUCT_PENDING_BIT was already set; in that case the
already queued work will run exactly once and performs only a single
bpf_map_put(), while this invocation has still taken a new reference.

Repeated user reference release cycles while the work is pending are
coalesced into one work execution, but each cycle increments refcnt:

close cycle #1      close cycle #2      kworker
-------------       -------------      ---------
clear():
  refcnt++
  schedule_work()
    -> true, queued
                    clear():
                      refcnt++
                      schedule_work()
                        -> false, already pending
                                       run work once:
                                         bpf_fd_array_map_clear()
                                         bpf_map_put()   (one put only)

Two increments, one deferred put => one reference is leaked per
coalesced clear. The pending bit is cleared before the work callback
runs, so a return of false always means an already queued execution
will put the reference taken by the first clear; the extra increment
has no matching put.

After every legitimate reference to the map has been released,
including the kernel reference held by a BPF program using it,
refcnt remains above zero, so the bpf_map, its bpf_array/bpf_array_aux
and the map ID are never freed. The leak can be triggered with a
program that is loaded but never attached: create a PROG_ARRAY, load a
program referencing it, and close the creation fd. While the deferred
work is still pending, repeatedly open the map by ID with
BPF_MAP_GET_FD_BY_ID and close the returned fd. After the program is
released, the leaked references keep the map alive, so
BPF_MAP_GET_FD_BY_ID still succeeds instead of returning ENOENT.

Put the extra reference immediately when schedule_work() does not
queue a new execution.

Fixes: da765a2f5993 ("bpf: Add poke dependency tracking for prog array maps")
Reported-by: panweiping <panweiping@bytedance.com>
Signed-off-by: panweiping <panweiping@bytedance.com>
---
 kernel/bpf/arraymap.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/arraymap.c b/kernel/bpf/arraymap.c
index 100aef6ce90f..82fe017f9a0e 100644
--- a/kernel/bpf/arraymap.c
+++ b/kernel/bpf/arraymap.c
@@ -1253,7 +1253,8 @@ static void prog_array_map_clear(struct bpf_map *map)
 	struct bpf_array_aux *aux = container_of(map, struct bpf_array,
 						 map)->aux;
 	bpf_map_inc(map);
-	schedule_work(&aux->work);
+	if (!schedule_work(&aux->work))
+		bpf_map_put(map);
 }
 
 static struct bpf_map *prog_array_map_alloc(union bpf_attr *attr)
-- 
2.20.1
