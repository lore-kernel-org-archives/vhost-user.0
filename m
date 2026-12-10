Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907603;
	b=EuVOMduEEPNoLfaijNM+TgAgX9Um0EH1drnEqM7cE0AmdMLNzIkZwdWLeCA3tkMZPyRF
	 WoAAh5n4Ebk1BMYdcC5kmTNjcJRf/8s6FWD85/3zoI1lwET3Dsk+7PI/4f3QxvDvoL6gE
	 HHtOOYseAwxHrVq4Y4OV9xnHssTvz16GmE+wzTVgbkKFVUVo4awglHIP9M5yFcFiw+sSx
	 zfXAGGnyTyGCBdLPlajEiBdRqF4jQVb1W/OhiAPWbjJ8xFihISUwB1FYJpjMJ8qAmp2sr
	 z/fmSyJiP8GqI+C1nzDVZVFlXFLxCY1dLD88x7xaT5NEygQ+QcgXkCao7po+ElLxKKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907603;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Message-Id:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=xcaL3eR82FrkBjGLFpjEJg/kdwugZQX01518yQIx9hM=;
	b=siywMuvtuqEwvIF7XoqKqOf7B2Q+m/u5R6JxnhNLcN28qRoSguo8q6MIIpOCqOWZ1zY5
	 8ScKlIR+z2A/SOwgfROiEnY9zj9MwiKIUYCBtDCydckmB5ajfxowIja3V6DKC5FYgTgY+
	 /o7Tso96mbyYzMhjo+kqBEMc7jdLtvZa1K+mbI0AvDo6TVdc4mpV6F/WyHgAXZu/iMCo2
	 +g4f9qJUWZDbo6g4I8LypqNiBu7UZdgIi4SiMN203UFevjcZ+KdyOkH2YNh05pE3x6Sn3
	 IS+d0xLw6t9hb3wWJ8HemReTWdt6ZSrdAV3RcfrURi7SsjzVlCGN/p6aNu4RX2HyWAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c4rWQeM2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B789606A31D
	for <vhost-user@lists.linux.dev>; Thu, 10 Dec 2026 13:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B789606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c4rWQeM2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796907603;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xcaL3eR82FrkBjGLFpjEJg/kdwugZQX01518yQIx9hM=;
	b=c4rWQeM2e7rx+rBZ8rTGPSREf/OtQlycMVWjhu3OHYGwz4N01aJDU2y4zxtmDvIOzzEMKk
	XkaelEYup6iqRNCSRBAl1z4FjcqxyPcQI5Qt2IMKNASiUs4WyS3Dr+b12LSWBahxmAlXUC
	ugkOSJL/oGdsd6oX7WOjvhuatBkGzh4=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-324-75o9hGPDPyyyj1vuDeoyGg-1; Thu,
 10 Dec 2026 12:59:57 +0000
X-MC-Unique: 75o9hGPDPyyyj1vuDeoyGg-1
X-Mimecast-MFC-AGG-ID: 75o9hGPDPyyyj1vuDeoyGg_1796907596
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A19B21800540;
	Thu, 10 Dec 2026 12:59:56 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 798461956056;
	Thu, 10 Dec 2026 12:59:55 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:07 +0400
Subject: [PATCH v8 11/22] docs/interop/vhost-user-gpu: document socket
 lifetime
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261210-issue-4848-v8-11-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 vhost-user@lists.linux.dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1739;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=RrJcCVVxxvfFEwvKTtX5Lcsr+JzfC7I72DKxGImBBgg=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIku4t+ZlymCEFUavIUu8brdoP+3pQmMP4uk
 iJxjhgPxLSJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiJAAKCRDa6OEJdZac
 5WfzD/49Vpl/mFyJPBoJsCjlZu0KgnqkE7JEBufjriYRYClTyIAq4Pv+DFtiABWeTtwq/FPwtEk
 FSVq//3sBmglitQlkUgQt/YgPnbTIGMSUwYzF/nmDkpdmAuG2Rssf8YX1gv2GL7apjzECWhtm3J
 hUN7P4OqoenjY7CwJ86COfZKsqA/e9iHOj+J7Ao9NvJG94sbPtSRW37/aPKIIjfVAUY1LMCEotv
 Twn9KsZmfnReZT3UJov3SVRPftRSnWuVtt99fIi7LzkFCynEIfOTDSUBKi/IqlLeNmpxkG595SI
 uwmwHUZJ6Tk00KOFu3MHiaGVdM/72omC9G4Pdhtd5c+ncIBEaK3TbJlmi1awKwB9cz+HpPLneGf
 dONgY/o9YcnOIO5T90ydDiFawxtYD3R0LRRUqhE19iqwi1CV19HU1skHGspiDfr75UfhKOzag7p
 2dNDr+FQCgg4UxyjsJm4wYr910CjkM9lmdc6qJhpeK+6Y3Soau1WHdFfu+K5DzHclRLuEdNmxNG
 x08beMV56h9thhLdKw5Tznc/N+zOpVIKhT/MJ6JD63WT/3iytK4A7Ehi+lEpCkKDtvR2AV4MYyr
 rQs5UKU2kJrY3d71x72rIUiGUlnzwzmYIWVK+kI5/FSB0WXrQqIoyYQwiiNZwJJYbJT085YoH5g
 k1aS9SB9VKIJ72A==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: 0-1fBS7kt0dMDFtt20tCtJW0rdARnHv-eAa8oNCIPb8_1796907596
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

The protocol does not say whether VHOST_USER_GPU_SET_SOCKET may be sent
more than once, nor what happens to outstanding replies when the device
stops. QEMU sends a new socket on each device start, and a front-end
may also keep the socket across a restart, so the back-end has to
replace the socket and discard stale replies.

Document both cases.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 docs/interop/vhost-user-gpu.rst | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
index 6e65a1b78741..0c9aafb1b46e 100644
--- a/docs/interop/vhost-user-gpu.rst
+++ b/docs/interop/vhost-user-gpu.rst
@@ -187,6 +187,24 @@ New messages and communication changes are negotiated thanks to the
 Communication
 =============
 
+Socket lifetime
+---------------
+
+The front-end may send ``VHOST_USER_GPU_SET_SOCKET`` more than once,
+for example on each device start. The back-end must then stop using the
+previous socket, including any reply it was waiting for.
+
+A new socket resets the protocol state: no protocol feature is
+enabled, and the scanouts, DMABUFs and cursor set on the previous
+socket are dropped. The back-end must negotiate the protocol features
+and set the scanouts again on the new socket before updating them.
+
+When the device is stopped, the front-end may close its end of the
+socket or keep it for the next start. If it keeps it, replies to
+requests sent before the stop may still arrive after it. The back-end
+must consume and discard them, so they are not taken for the replies to
+later requests.
+
 Message types
 -------------
 

-- 
2.56.1.663.g77904e546de3

